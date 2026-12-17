Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514030;
	b=nrNef7tCtT8z/jZRBLa9v09rxaD4RSFoUH4iOW2DCg+EZQUFApZLY9QGRSnzIDw4tJyU
	 RtnenXyTusVmhUJTRQbZGpPiaEGBcJR88BtNO0UlIElaMDkrXdtQOcdpXTKWjMQq/AKhp
	 XAavMBjq3ZWIaQTeuKFgMDzdfa1+3ehOLEkHDjsNfTPzMRVEWdCgSIccAIQ3a03mz6HLa
	 B3Gs72/rivSqq7gUvPOEA/nX2q3LWGc+BOXro8bEPbErK/3ttdxYFV/6vM8mwtDeTsaHz
	 yWktahIW0FjazpQ8I3sT3RSOQVq6kjwniSytjazMuXlvuKF88cqOzWVW4ouSXkAz8og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514030;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Sn2TuZjj3G5h/ZvJ9CVDMXa6mD7HS/B1UTghUXBLYuA=;
	b=JpzOKbwaS8BVyWi9/J9l/EVz9aY0+2NSIKVUHfYW3yYKjvKCiUTjAqsFdHCsc6Ayfpsx
	 HMSY12BLSDARpRAQogAihVsVRBr/K9OY+WoKO/OJfPN7H+5LVajxvIS6MblumcYUP62hV
	 OI6zjjs3YUQNvd4XCnky1DoMu9bEqK/GP3fvRJrEjZBrASKMZHDGL1RSw3nUhIkKUfjnv
	 Sh+0HS41eRb+XbNzP+HP1yvF89myfxpROgfAHtDiTuszzpY5skMzJMIa2qVBUocmwEJSo
	 YbQv4cKXW1mmSN4EpspHnqNOLJiD8n5KPRLnVy/C0d4RY0tDNu+JiLlCInuYmpDK3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3LFDgOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BB2606A329;
	Thu, 17 Dec 2026 13:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3LFDgOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B5A1F01565;
	Thu, 17 Dec 2026 13:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514029;
	bh=Sn2TuZjj3G5h/ZvJ9CVDMXa6mD7HS/B1UTghUXBLYuA=;
	h=From:Subject:Date:To:Cc;
	b=J3LFDgOfjSahA26xCJd36WAGCbXO6pXWXEUCAI0F0hpw5+ldIS9GxsbjXAXbeIZGd
	 tcPysXP/vXDjC+NzTAT2luXA5c5L3b8JqfB9p6BBXDLC8ke8wyNCX+sjiLTxNWc1VJ
	 R5zoY8pSXpJKkzSYG8nPXNON7JLic1gaEUe3CpAxEBN9aaYDeZxm7PDzjq7McP3XKO
	 PzcEoduWr7ji2QvBMbf1BEhCGqx2gPivm/XaHIGCfos8SyTnNcxF8a1TZrWdQ+bkmD
	 ZJb5rwSGLTSDbb6rrWkCxmq/RLjViiK0YwC5fuql/3/F7lM4SJ3LQARCARDmfjpZ52
	 v6k5rdka5Hyxw==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v2 0/8] nfsd: a pile of bugfixes
Date: Thu, 17 Dec 2026 08:26:44 -0500
Message-Id: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/03MwQrCIBgA4FeR/6yhtrnhqfeIHWz+OWnoULFi+
 O7RIOj6Hb4dMiaPGTTZIWH12ccAmkhKYF5McMi8BU1AcqmEFD2zuKIrmT0LQzXIDs+qE2iAEtg
 S3v3ryK4TJbD4XGJ6H3cVX/016r+pgnE2ql6MfJitkbfLA1PA9RSTg6m19gEJgDvSpQAAAA==
X-Change-ID: 20261215-delegts-wt-e6724e3641ea
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3876; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=KFnNBcLbo4CNfTObRS1zv0WH3dQZn5kwlGNfzZI61dU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+MjX74T9pDrftPeCbuD2nyzJIYk1xbez+8Zs
 ba0mxr4GeuJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPjIwAKCRAADmhBGVaC
 FV0qD/0ThuoOCHJ94zEJvPyFedOw5WWTaIfxh1EVEW1uc21M+KCU2E86J8A5+dnl0X9UI7JlLsz
 asUVbDXk0r/VTUWnzyon0p7xPGbUN544Q7kQeHUOjCdkeh1qwCzSOrx/CJ5rHol6GBjKyTgI6tR
 2s4lDaylfLRK3n7eK8LQqR4S7PG5x+CxJwzw37abm8TeNAESLTNrvrMVOd7Rw9HkQHcCk1K2lyU
 erhGCTGyWBCyqviTAB/5HUsPPXkYWd/jN9E2EA2irKbFxKcTf7RlOKh2N6GISokQ2EeW/XyVW53
 df85skUUZzrQRLpCDs7T+QPkMH/cu0j/STI6fCg7EoXO2EqK5fNWmLk1kW1+sw8yfHQ13HzNP4Y
 CQDWuZInwHkuemmHX4BV7r6fmgcurX8RWhScCI46oZw/7yAD3IqeS0cc0xatzgoOJTLu7oA4MGh
 pWYXi+NdtqfZX++CiCNVOsI+WWD0YkkA3QS+DLsmldg7RXEF8CgWxgxPb0cH/NImQ9wIDzNQ9rQ
 q958YjZUCT755HiGh8j/U8tS7E86xyAtk6vVMZIPeV/aeDNzLdWfCRFPSeeUJXurJIsei9/6NEz
 J5L5f9IZNtCBJC2Q8Hq/HiUKzHRHFnoHtGT4d1od3B1uyio36qktqa9MDBp+pF/g8Df6Al97p9i
 EuP13Re9+2EIOig==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This is a pile of random bugfixes, mostly involving the delegated
timestamp code. Note that there are some new additions since the last
posting.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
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
Jeff Layton (8):
      nfsd: don't wait for a frozen filesystem when unlocking it
      nfsd: don't requeue a callback that rpc_call_async() has released
      nfsd: order the dl_written test after clearing FMODE_NOCMTIME
      nfsd: do I/O under a delegation stateid through the delegation's file
      nfsd: publish complete CB_GETATTR samples by generation
      nfsd: ignore a stale holder time after the holder's plain time set
      nfsd: count a timestamp delegation the holder wrote through as modified
      selftests/nfsd: test timestamp delegations as a local process sees them

 fs/nfsd/filecache.c                              |  18 +-
 fs/nfsd/filecache.h                              |   2 +-
 fs/nfsd/nfs4callback.c                           |  42 +-
 fs/nfsd/nfs4proc.c                               | 215 ++++++-
 fs/nfsd/nfs4state.c                              | 700 ++++++++++++++++++++---
 fs/nfsd/nfs4xdr.c                                |  20 +-
 fs/nfsd/nfsctl.c                                 |  43 +-
 fs/nfsd/state.h                                  |  91 ++-
 tools/testing/selftests/nfsd/Makefile            |   3 +
 tools/testing/selftests/nfsd/config              |   5 +
 tools/testing/selftests/nfsd/nfsd_deleg_times.sh | 312 ++++++++++
 11 files changed, 1284 insertions(+), 167 deletions(-)
---
base-commit: 70b4a5412c602c818fd56003d094a852d819a629
change-id: 20261215-delegts-wt-e6724e3641ea

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

