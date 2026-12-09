This step recreates feature2/ex7 from the current main (no spec.txt). Push it, then Actions -> Vehicle Assembly -> Run workflow -> branch feature2/ex7.
Expect: the three deploys skipped, everything else green including the two compatibility_check boxes. A branch keeps its own copy of the workflow files, which is why the old feature2/ex7 still had the Part 1 workflow.
