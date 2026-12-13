Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169627;
	b=xzhyLXQ3GkVqjxod/7c08s63VmTDi1s+bxzdlKbzUIDn8PbtvRYZ1PtKHtE8oYph6I+o
	 LBDYFL1hdK0N4edwipkGn1cfjAEngof3/QD6xO5mY7u6x2MJM3SvxsPlmqWZymQrLaDMX
	 Wf3NdRu+lqqVzo0UmDhWm8aA9qlTlhDPN6qrn8n/xSDDj9MNMl3rs2sQs+1dO61rI2fjO
	 M6LfiUEIDaDihuRJ+yWtSqHyrzJeQEyo2rPRgFzzJoSNKN0hBuYewKZlXUlWpbDUSCMkc
	 0O2YupZCBnPYI1J8M7UAkTYMJZ2ZI8h2zl14GQ1FFs8BUda47YuDuAvbR0Pq+XuuV7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169627;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=kClIbtXnsAcYa8Ax4xNMN5rcJY/dr+u2NQMOj469JD8=;
	b=DQHIPJjtkPx4CeK1Vzp2t5rtTOGceCkYuygEx24pkAa0Ba9c8tCyAJCPD33yu5Yxjrqn
	 crmJTToYsh+JA9c+wMJhkLgDREEBwG78mFn6mMbSYEdPOq5ET5SuPhhnGHC1AgCh3r4v+
	 ywy87UxtyqHzDydUmSXgmY0dI8f2LbEAncIQi9ytVqVQSBZJpSJb85bEafDMxTWsfTNxb
	 6xV8ND7XjDkMtVIZhTp/rnjanZWNJuC20zeqvnkDuPKcw8jBhD6Vm5s8oXuUCguLJfzVQ
	 Q7hv21KHv39NQtC+F92E0Mxj8C9AG2GSOELSyWdc/bsbF1tovCdkJDoPwIELkFYWZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh10IXc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5946B606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 13:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh10IXc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090E41F00936
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 13:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169626;
	bh=kClIbtXnsAcYa8Ax4xNMN5rcJY/dr+u2NQMOj469JD8=;
	h=Date:From:To:Subject;
	b=Fh10IXc6hkXGH4NJkKnzQgc9n5TVbSfXAfkfdhmM2aIqYAqD76bh5vhGve/6Vvqff
	 OOUTcLCT3tT6gMJkOBzYCr4Honnd21IECTGARAZUi6NLo7Pg/dcNjuURqlqkRylK6O
	 a8Ecr+eSqxnGhNZlInulvpLMwu1HrBeEN+ImLZmf4qBRLCy1Br78GQxTmTORHTEXhr
	 5V/lBu801B7zAuzzBBKvxz0Z5N8Y5fcHZskEBkxf6pDtFd8oPeKm6xuxpFOakxPK7v
	 2DfM0wP0d70M/vVYZtYQgAZ8YtapUc2EOvVjpIBXlfqxMjB7mfLQ59Z0tZh9T0luB7
	 PKvznevVDqYMw==
Date: Sun, 13 Dec 2026 21:46:56 +0800
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Subject: [Possible Bug] NFSv4 20+ min client recovery stall after server-side
 exportfs -u
Message-ID: <ax5zKS6O7HHO6mLH@zlang-mailbox>
Mail-Followup-To: linux-nfs@vger.kernel.org
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi,

## Background:

Currently, xfstests only supports NFS client-side operations, which we
can tentatively call it "legacy" test mode. Recently, I have been working
on extending xfstests to support unified control spanning from the upper
fs (e.g., NFS) down to the underlying fs (which we can call it "modern"
or "managed" test mode), see:

  https://github.com/zorrolang/xfstests/tree/for-nfs

However, after expanding the NFS cycle mount from a client-side-only
operation (legacy):

    client umount nfs -> client mount nfs

to an integrated cycle mount covering both the upper and underlying
filesystems (modern):

    client umount nfs -> server exportfs -u -> server umount base xfs ->
      server mount base xfs -> server exportfs -o -> client mount nfs

I started running into some stall issues.

In "legacy" mode, generic/672 finishes within 2 minutes. In "modern" mode,
however, it can take 20 minutes or even longer to complete.

## Description

When an NFS export is removed (exportfs -u) and re-created while the
client keeps another mount of the same server alive, the server sets
SEQ4_STATUS_ADMIN_STATE_REVOKED (0x20) for the affected state.  The
client's state manager then enters a recovery retry storm: the reclaim
of the revoked open state fails with ESTALE (-116) and is retried in a
tight loop for roughly 20 minutes, during which every open/state
operation on the re-mounted export blocks in D state.  The recovery
eventually succeeds on its own and the workload resumes with no data
loss, but the ~20 minute complete stall is orders of magnitude longer
than the seconds one would expect for a clean recovery.

Observed on Fedora kernel-7.4.0-0.rc6.261210g07aa4b02beee.49.fc46.x86_64

## Environment

- VM: qemu/KVM VM, Fedora 46.  The nfs server and the client run on the
  same host (NFS_SERVER=localhost). The exported filesystem is xfs on a
  block device (/dev/sdc1).

- Kernels tested:
  - 7.4.0-0.rc6.261210g07aa4b02beee.49.fc46    -> stall ~20 min, self-recovered
- nfs-utils 3.1.1-0.fc46 (exportfs, rpc.mountd)
- fstests: https://github.com/zorrolang/xfstests/tree/for-nfs
  (managed nfs: base fs = xfs on /dev/sdc1 mounted at /mnt/scratch,
   exported as localhost:/mnt/scratch/nfs-export, client mount at
   /mnt/scratch/nfs-mnt; TEST mount lives on the same server at
   /mnt/test/nfs-mnt and stays mounted across the repro)
- Reproducer test: fstests generic/672 (reflink vs mmap-write race:
   2x64MB file init, scratch cycle mount, background mmap+mwrite loop,
   10x1024 _reflink_range)
- MOUNT_OPTIONS="-o vers=4.2"

## Trigger

generic/672's (from https://github.com/zorrolang/xfstests/tree/for-nfs)
_scratch_cycle_mount performs:

    client umount nfs -> server exportfs -u -> server umount base xfs ->
      server mount base xfs -> server exportfs -o -> client mount nfs

The exportfs -u makes the server revoke the client's state for the
export.  Because the TEST mount (same server) keeps the nfs_client
alive, the client's lease/state machinery survives the unmount, and the
post-remount opens on the scratch export hit the revocation.

## Evidence (Summarized with the help of an LLM)

1. Protocol level (rpc_debug=0x7fff, dmesg) — the server revokes the
   exportfs -u'd state on the first post-remount open:

     nfsd4_sequence: slotid 0
     NFSD: nfsd4_open filename  op_openowner 0000000000000000
     nfs41_handle_sequence_flag_errors: "localhost"
             (client ID 62971d6bde85c09a) flags=0x00000020
     nfs41_handle_some_state_revoked: state revoked on server localhost
     NFS: open file(test-672/file2)

   0x20 = SEQ4_STATUS_ADMIN_STATE_REVOKED (the administrative
   revocation caused by exportfs -u), consistent with the
   nfs41_handle_some_state_revoked message and with the test mount's
   state remaining untouched.

2. Reclaim failure (first capture, no debug): the recovery fails the
   in-flight open with ESTALE:

     NFSv4: state recovery failed for open file test-672/file2,
            error = -116

3. Wedged processes in D state (uninterruptible):

     xfs_io  D  update_open_stateid
             nfs4_do_open -> nfs4_client_recover_expired_lease
     xfs_io  D  nfs_wait_bit_killable
             nfs4_wait_clnt_recover -> nfs4_client_recover_expired_lease

   Every new process spawned by the test's loops wedges in the same two
   functions; the test makes zero progress while wedged (check log
   frozen, no output for 20+ min).

4. State manager retry storm (function_graph on the stock kernel,
   filtered to nfs4_state_manager / nfs4_wait_clnt_recover):

     0) ! 237.306 us  |  nfs4_state_manager [nfsv4]();
     0) ! 221.035 us  |  nfs4_state_manager [nfsv4]();
     0) ! 354.676 us  |  nfs4_state_manager [nfsv4]();
     1)   0.574 us    |  nfs4_wait_clnt_recover [nfsv4]();
     3) ! 160.395 us  |  nfs4_state_manager [nfsv4]();
     3) ! 169.087 us  |  nfs4_state_manager [nfsv4]();
     3) ! 275.656 us  |  nfs4_state_manager [nfsv4]();

   The manager runs continuously for the whole stall (hundreds of us
   per iteration), i.e. the recovery is being retried, not deadlocked.
   ("!" = function_graph timing anomaly markers.)

5. Self-recovery and outcome:

     modern mode: generic/672  1838s  -> Passed all 1 tests
     legacy mode: generic/672  139s   -> Passed all 1 tests

   Same workload over legacy nfs (no export/base teardown in the cycle
   mount) takes 138-279s.

6. Server side stays healthy throughout: nfsd threads idle in svc_recv,
   /proc/fs/nfsd/filecache drained (lru entries 0), no XFS errors,
   xfs log head/tail normal.  The stall is purely client-side.

## Reproduction (fstests)
1. Get the test code from https://github.com/zorrolang/xfstests/tree/for-nfs
2. Config describing a local base fs (FSTYP=xfs, TEST_DEV, SCRATCH_DEV)
   with a local nfs server (nfs-server active, exportfs available).
3. ./check --fs nfs generic/672
4. The race is timing dependent.  Runs either pass in ~2-3 min or stall
   ~20 min and then pass.  A run that stalls can be watched via the
   results/generic/672.full freeze and dmesg/function_graph traces as
   above.  The stall tends to fire more often on the first run after
   boot or after heavy prior nfsd load.

Minimal repro sketch (unverified): keep two mounts of the same server
alive (test + scratch), exportfs -u the scratch export, then open files
on a freshly re-exported scratch and observe the open blocking in
nfs4_wait_clnt_recover for ~20 min.

## Open questions for upstream nfs

- Why does the recovery take ~20 minutes of retries instead of
  completing (or failing cleanly) in seconds?  What changes at the
  ~20 min mark that lets a retry succeed?
- The -116 ESTALE reclaim failure: the base fs was unmounted and
  remounted (same on-disk fs, same inode numbers); why is the reclaim
  filehandle stale, and why is the failure not terminal for the
  recovery?
- Why does the recovery-failure path not wake nfs4_wait_clnt_recover
  waiters promptly?
- To avoid this kind of issue, I've proposed a temporary workaround
  on my fstests side. I'm not sure if this makes sense for NFS:
    https://github.com/zorrolang/xfstests/commit/878065cdb14174106e7296d94bd3dfe2936fbb22
  or any better idea?

Thanks,
Zorro
