# Import integration request

This branch owns GenericRigidity/GlobalGluing.lean as its public import bundle. After checked code is published, the coordinator should integrate `public import GenericRigidity.GlobalGluing` in the shared GenericRigidity.lean. This note does not change the coordinator-owned file. Root will test the exact import in an isolated temporary entry point and record its result. No module or theorem is marked complete at registration.
