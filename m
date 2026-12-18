Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598705;
	b=dGl/Ho1R28styBlfdk/oouROXLvEwRyYEaI/GPLKBd94nkuM7Fw3r/yJVp+d/H5F3E+w
	 8I9PLAhRQtjQ43BQ9kQIor7Lx+QJe0Ffl6ItxSdht8ImcYWn6vTGdGuWSIi/1XGYBMOL9
	 sFouWj28kxtC3ADAMqbeGp/jQBQ4hPGXnpz+yrhhBm5/LxRRb/xoHBTlbi10frlP+cH6U
	 pOP8ljexCjdMP9EwVLUYoyEuP1wnVeWRdzn/ZgFzMibAdE0dfAOe8obvUi5PsVFPd3cOn
	 mgIgzY3EsWLaYVIzS/Tlfb1zL/vudhoFsUM47Avz1CmzUKtiNL2a0/FiONkfiVfGAsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598705;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/f4fpdJeDLtdjCNnMNzIqLrWXdOKvqlcs3SaADNstyM=;
	b=l5NS+dpaL5z8PBGNTp8wIsgZeVOMwvbPtMh+shNorSzzTt8JYZj2XyxQhUOqMGMDYaqi
	 6uR0klf9UbIh5V8QuvF3nDD15QT2dnKtRTMvXjLyY49KWWOfKYroJRdafN8wQ74x9dIH9
	 DADMFSXxcka1xWiQyAOAJHR7wmv2WbVPIvADRyND1t0LRmph43U3tZU+gkJe5TSInNSue
	 NJTTl0ZzC7yxGm/NRncMRt8+pZlGKV4g1jI9oqn68AUELyzVxRxqUP6u5lzvwNzJLkrtQ
	 lZef2P2YNtkiFkkFxFOZsGXRI1PszamhPGjZy3cgFtb+AXfpE7uiw4+HAd5NEIMC2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4fyxnBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D2E606A68F;
	Fri, 18 Dec 2026 12:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4fyxnBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B6D1F000D9;
	Fri, 18 Dec 2026 12:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598705;
	bh=/f4fpdJeDLtdjCNnMNzIqLrWXdOKvqlcs3SaADNstyM=;
	h=From:Subject:Date:To:Cc;
	b=S4fyxnBTvbdLUhrEPrrN2zrH7xe+cvC41IBijHjOEitOtlk4szudGq1BADZNirSml
	 s3lAyvdXeTYSOaU+KB/3UaBaMEpKY3D+8pEQHB7+2sP4FBFWZMuH7noJTcpRT0tLgl
	 /InT0PLskjJfqf8QHavg5pQaUQZuz7W23hultym1CnUJXzvkRUw8SNQTOKzR03u3nd
	 e+Gte7To8IOAgF2sV5JBeLqDYjIa+m4wEyQBEVPsLafr6hj86T9ySPt+W6244W1iow
	 tfAZQ/xtuDdmZQvyf6nq7yk4mHDEHXNhAM2bHTngd1mSO2Bvs/Xy/cnQN2KTfY4fbw
	 NAq9fYYI7Q8BQ==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v4 00/13] nfsd: a pile of bugfixes
Date: Fri, 18 Dec 2026 07:58:05 -0500
Message-Id: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNywqDMBCF4VcJszYlk+iYuup7lC68TDW0aEkkb
 RHfvSgUlNLtge8/EwT2jgMUYgLP0QU39FCINBFQd2XfsnQNFAK00oQaM9nwndsxyOcomXKdsqE
 UuYREwMPz1b3W2PmSCOhcGAf/XtsRl/WboW0molTSUoZW5XVT6up0Y9/z/TD4FpZO1Fub76yWS
 pJVZJEQqeIfa/5bs/wai0dlSmOs2tl5nj9WR8s9HQEAAA==
X-Change-ID: 20261215-delegts-wt-e6724e3641ea
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6693; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=TRz7mX/PQETNRuYdFbY3jZFTOZErm98Kx94X3AueiHI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3okn31VgRGtnrG0uY2JysdoUPclO67Lo8ij
 e51bSE4G9qJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt6AAKCRAADmhBGVaC
 Fd8cD/wKvZO6Tu/2zV1oOKZa+0LUGnYN/t6MkZtRJ4IznQG+67Kd89jmElscnGi+XliZMIAeDdv
 R3pBRcxy2xMSZI4SH4G6ICeWtX3uQ2H1RG7AHz90gPYRVFe+mSIAP3uMJRVEcAwX14fDnMmpwxI
 og+Gm7Z5WXlBkFHjiuxogs4y5X1uz0vU7Fc4DVh47jxy445BAhcWgoRaT1/wxHfB9LaPzMNnUb1
 0xTNbMu7SJ3ntzddWFoC/obtXFkK/8A4fUVWIS+TB2TOigT/mduwFIoibhPDLazZ5BBbVO6HNCr
 ev+ttVQD4mmmil0dszHNxxAnnp5nX+7voBXSyhzu9Qp2pQY+966JfJqcenoN17qbFtmsqq+XdV2
 uQtzKILJFFRx/dWv3muUpcqsqFdHjhSd2ak/JautU+ACdVRDFpL3azgof9Z9eePpUrnZDIdkM7O
 zwL9v8topEcnRgCbF887RKNZq8hpkvBoJjRz36jL/wqACwo0UKzhVekfoQARLtXWFF46lLoCqJh
 EB8ZNEIp/dvD0mhCRaSh6/Lm6cBWWk0gwkH/5pL8iJthwpMuYkRqLDwyZiJm9KhySK62R4ZHKtD
 +3RNJV0Yezv7WH84GEPm7hJIbA5RvWNr8fifZ/ct9bzDSsLDgeQiFajJnoPPpnhRSj2VXWKuqdI
 +ZTGeidZkdliSDg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This is a pile of random bugfixes, mostly involving the delegated
timestamp code.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
Changes in v4:
- Frozen unlock: split into five patches: the up-front check, cached
  file closing for an export, COPY cancelling, the finalizing enum, and
  the revoke walkers (Chuck). The walkers now only trylock st_mutex
  under freeze protection, and retry for up to about a second before
  returning -EBUSY. On overlayfs an OPEN can hold st_mutex while it
  waits for the upper filesystem to thaw (sashiko).
- New patch: stop cancelled COPYs after dropping nfsd_mutex, so that a
  freeze starting before kthread_stop() returns stalls only the task
  doing the unlock; nfsd shutdown waits for them (Chuck).
- Frozen unlock: document that lockd's deferred final fput() can still
  make the task doing the unlock wait for a freeze that starts after
  the check, without holding nfsd_mutex (Chuck).
- Ordering: test FMODE_NOCMTIME again under flc_lock after marking, so
  that a delegation granted in between can't hide a missed mark
  (sashiko).
- Recall before a plain time set: wait up to 30ms for the DELEGRETURN,
  as nfsd_setattr() does, before returning NFS4ERR_DELAY; check for a
  lease before the permission check, and recall only after the ACL is
  converted; WRITE_ONCE() dl_time (sashiko).
- Link to v3: https://lore.kernel.org/r/20261217-delegts-wt-v3-0-8381903a3380@kernel.org

Changes in v3:
- Do I/O through the delegation's file: check under fi_lock that the
  delegation is still hashed, so a WRITE can't use the file of one
  granted since to another client (sashiko).
- Ordering: mark again after every data change that finds
  FMODE_NOCMTIME set, and set the times if finalizing cleared it in the
  meantime; covers a delegation returned and another granted during a
  WRITE (sashiko).
- Stale holder time: replaced the lag with a recall, retitled "recall a
  timestamp delegation before its holder's plain time set". A holder's
  plain time set now recalls its timestamp delegation and gets
  NFS4ERR_DELAY; the retry after DELEGRETURN applies with no delegation
  left. This drops the v2 lag and the fixes to it. Recall only if the
  set would be permitted, not for a SETATTR that also sets delegated
  times, and only once per delegation (sashiko).
- Count as modified: CLONE/COPY mark the delegation when they stamp,
  found through the inode's leases, instead of before the operation
  through the destination stateid (sashiko).
- Link to v2: https://lore.kernel.org/r/20261217-delegts-wt-v2-0-6806816116be@kernel.org

Changes in v2:
- New patch: order the dl_written test after clearing FMODE_NOCMTIME,
  ahead of the delegation-file I/O patch, so that ALLOCATE and
  DEALLOCATE mark the delegation before they use its file (Chuck).
  CLONE and COPY don't mark it, which would make DELEGRETURN overwrite
  the times they stamp; they stamp if FMODE_NOCMTIME was set before or
  after the change, and CLONE after a failure too (Chuck)
- Frozen unlock: take freeze protection in the revoke walkers, before
  each lookup and until the put, not under st_mutex (Chuck); finalize
  delegated times under the revoker's freeze protection; don't cancel a
  COPY whose other file is on a frozen filesystem
- Delegation-file I/O: leave a directory delegation's file alone, so
  READ and SEEK get NFS4ERR_ISDIR again (Chuck); READ_ONCE() f_mode
- CB_GETATTR samples: issue under fi_lock alone, without deleg_lock
  (Chuck); publish only successful, complete replies and drop the
  ->finalize callback op; drop the REQUEUE test in ->done; choose each
  reply's change attribute and size under fi_lock, so a waiter with an
  older sample can't pair its size with a newer change attribute (Chuck)
- Stale holder time: during the lag, ignore any holder time but the
  set's, so a forward set can't be rolled back; mark the set in progress
  before nfsd_setattr(); check the lag under inode_lock for a SETATTR of
  delegated times too; keep the lag's end in 64-bit jiffies; clear
  dl_written and mark the file modified on a successful plain mtime set,
  so DELEGRETURN doesn't restamp a backward set after a write (Chuck)
- Count as modified: ALLOCATE and DEALLOCATE are now marked by the
  dl_written ordering patch; CLONE and COPY set ncf_file_modified
  instead of dl_written (Chuck)
- Selftest: run with LC_ALL=C; re-exec through bash and the resolved
  path; restore LOCALIO only once the test has changed it; exit with
  KSFT_SKIP if neither test got a timestamp delegation; fail the flushed
  write test if the client's mtime didn't move with its write (Chuck)
- Link to v1: https://lore.kernel.org/r/20261216-delegts-wt-v1-0-8651807cda2b@kernel.org

---
Jeff Layton (13):
      nfsd: refuse to unlock a frozen filesystem
      nfsd: don't close an export's cached files while it's frozen
      nfsd: don't cancel a COPY that waits for another filesystem's thaw
      nfsd: let a delegation's revoker hold freeze protection for finalizing
      nfsd: hold freeze protection while revoking each state
      nfsd: stop cancelled COPYs after dropping nfsd_mutex
      nfsd: don't requeue a callback that rpc_call_async() has released
      nfsd: order the dl_written test after clearing FMODE_NOCMTIME
      nfsd: do I/O under a delegation stateid through the delegation's file
      nfsd: publish complete CB_GETATTR samples by generation
      nfsd: recall a timestamp delegation before its holder's plain time set
      nfsd: count a timestamp delegation the holder wrote through as modified
      selftests/nfsd: test timestamp delegations as a local process sees them

 fs/nfsd/filecache.c                              |  18 +-
 fs/nfsd/filecache.h                              |   2 +-
 fs/nfsd/netns.h                                  |   2 +
 fs/nfsd/nfs4callback.c                           |  42 +-
 fs/nfsd/nfs4proc.c                               | 228 +++++++-
 fs/nfsd/nfs4state.c                              | 680 +++++++++++++++++++----
 fs/nfsd/nfs4xdr.c                                |  20 +-
 fs/nfsd/nfsctl.c                                 |  48 +-
 fs/nfsd/state.h                                  |  77 ++-
 tools/testing/selftests/nfsd/Makefile            |   3 +
 tools/testing/selftests/nfsd/config              |   5 +
 tools/testing/selftests/nfsd/nfsd_deleg_times.sh | 312 +++++++++++
 12 files changed, 1269 insertions(+), 168 deletions(-)
---
base-commit: 70b4a5412c602c818fd56003d094a852d819a629
change-id: 20261215-delegts-wt-e6724e3641ea

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

