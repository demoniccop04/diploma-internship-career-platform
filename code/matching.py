from dataclasses import dataclass
from typing import Protocol


class MatchStrategy(Protocol):
    def score(self, student_skills: set[str], required_skills: set[str]) -> float:
        """Return a relevance score between zero and one."""


class SkillOverlapStrategy:
    def score(self, student_skills: set[str], required_skills: set[str]) -> float:
        if not required_skills:
            return 0.0
        return len(student_skills & required_skills) / len(required_skills)


@dataclass(frozen=True)
class Internship:
    title: str
    required_skills: frozenset[str]


class TrajectoryService:
    def __init__(self, strategy: MatchStrategy):
        self.strategy = strategy

    def rank_matches(
        self, student_skills: set[str], internships: list[Internship]
    ) -> list[tuple[Internship, float]]:
        scored = [
            (internship, self.strategy.score(student_skills, set(internship.required_skills)))
            for internship in internships
        ]
        return sorted(
            [(item, score) for item, score in scored if score > 0],
            key=lambda pair: (-pair[1], pair[0].title),
        )
