Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533314;
	b=ZZUuhD/2RHonpaBUcdCYtN2qPWYNpf0zfiT9y/PaVIFzPAaUcr5fRQVmNaeRgYP9TxSI
	 7SLWzrdKGgaThcOTuxSyI+4TI43z8UQd/Zx3SOEFW3lMMzZQr8K6SJtsqv40iPl5kuH3a
	 0VPI0sJodlLSqFIGKFEPgDWQIV/TypwGTG7tnf1Ii+TZxCZofu4GO+YgFX1H3INi2Armg
	 GoJ4ObkmwZZ1PFun8CUkqKpkwjlx3aJSP2XN88M27P2t0MlfTWE8IPkOLDndk+P4WCeg8
	 M0SF41aysC7V6hveVB/sXz9CQspZttCk6KuOnhu6qFmaMj1to/0OWhcVAvIx14+mNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533314;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=T3WUFbiPbEiDunATpev+iJYMOyDA7R+lZh6pevD2KeM=;
	b=TqmR6A3a+ucHDLs+1v4bV+JeGjvS8PwNAAsr5FwMBJ4FD0AFPoZ93xqWB0gUm+dPIyw2
	 +fH9nSAj5Q9j6jMz+6uuxpqEEkKSzH/ztP5fDbQDySuczRUH1CUAhNaTwFzFXthNluHDD
	 Re2nJ+IpcGwdkylZ6wMkdxiq//BgXVGDLlduvyyzQNv07LylToyESAHXbwhZqCYfKyzNs
	 7NE8hbpkSheHNASqT4WDocw1cvlHwbRw1ivaiom6M6bJaHHNI/4Mf13+f18Sx2RCR3oLP
	 4RhKdmK92MZ0T0l1E1sU6m6JR/el+AoHEC8dPMvkKFe2HBGyIAV1eT1uj7SUpHdH2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7kSDEH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6F6606A691;
	Thu, 17 Dec 2026 18:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7kSDEH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42151F00AE7;
	Thu, 17 Dec 2026 18:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533313;
	bh=T3WUFbiPbEiDunATpev+iJYMOyDA7R+lZh6pevD2KeM=;
	h=From:Subject:Date:To:Cc;
	b=I7kSDEH5adPg2+t4J5sUH82o4xrI0Id2rMmogEbUKwmlfzUhys6MdeRnXXKKULSXc
	 cJju6BVFArcPW/zos1zLir1/pjtQmfwVLPdV/zhxGSETx3w13iHBFbA1Rpd0VWjzeh
	 fUSK9RyqiryxEqnmsbEm9xrs4g3hMeQ3+uI6ezh52NwcGtUtwiP82Tid9z+cJsNmO9
	 8dkamUsRZsNNwJXIpOPZpKFJ+8umRpzyDd1pcj0dWGFpcYhgQR95e0fVpGbWRO8id+
	 VqXMgRkKD6UNjRn7aEvYmK85tW666KxN9RzAzm2716Yzla9wti5PcHtug9N0us4YRz
	 E77WkX0+tpq0A==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v3 0/8] nfsd: a pile of bugfixes
Date: Thu, 17 Dec 2026 13:48:16 -0500
Message-Id: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/1XMTQqDMBBA4auEWTslE3UMrnqP0oU/Uw0VLYmkL
 eLdi0JBtw/et0AQ7yRAqRbwEl1w0wilShMFTV+NnaBroVRgtGEylGMrg3RzwPeMwoXJJOWMpIJ
 EwcvLw3127HZPFPQuzJP/7nakrf4ZPjKRUKPlnKwumrYy9fUpfpThMvkONiea41ucXoMa2Wq2x
 ERcy+ld1/UH1r3o3uEAAAA=
X-Change-ID: 20261215-delegts-wt-e6724e3641ea
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5081; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=cKzky0e3YkhV6cKGfKX47jjr3UMwq+im7TpzU9e48ww=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJC597mBbn+0V7KvGFqiVx5tChbd8Hz/8TdTb1
 H8VG5RNzqyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQufQAKCRAADmhBGVaC
 FZ+MD/91Sz6T4zFyzavg+ZQiQJDK97KgoUKtSduKX6eO/Ro7KY/Aj8OEiKzmh06gdDDJMWLtH9E
 7tpf8G7YdZl8ZvG9cSqdyLCRlUaJYrRQjSdVwS+M46+HSGrlaeKbuzLZISstnyH1c3r9rH7GRVq
 SpDN3ZoF1+EP+7yTGRcjgW9WpXaiEK/gZZSkqOtXwuzs5RNGbDyl3ygBYHVn7trIOh8PTKOzIog
 UP686LFBe3B9ucAKIKsgfvZCCsplp7QGbjRP70qnFwpmoPzdclT7ggq3qmwFmWkcbARvllEXnsf
 4XEbaFi1SZMFlDfmIYoNsXCoJh6BZtDNvtsOU3MXpSv+s8ciadB6nPEkqMSDfege1tXBQt4H4o5
 KLUfFSJsOrXs3JEU/jrPvwbXIj8iX+1BfgQqwASwRdFsmWNMvz0PVN92XiUidehcEyTGGcmCFyT
 UcwYLHwvz8/BZac7/L9/8MYrir5ahMlp7AcH9XKUx2IUIMi1/99Ho9nUgk5QKp5zPzMJ0igKTo8
 J5AsDIGJZCXsFK7eHxHX+qyK7LccrxroL3ickp+o60KapoZO8/eAoQqZYnQULI7cmyysD5ks5dk
 gwuXPEHwyLDmiC53L2zEEwEtSTcu+pM2gPHaslsgAv80IIQP4b1ZsW9MGFk/PHw7by/y4wPZwl4
 awNtp4v5S80P9UA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This is a pile of random bugfixes, mostly involving the delegated
timestamp code. v3 replaces the stale-holder-time patch with a simpler
one that recalls the delegation.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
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
Jeff Layton (8):
      nfsd: don't wait for a frozen filesystem when unlocking it
      nfsd: don't requeue a callback that rpc_call_async() has released
      nfsd: order the dl_written test after clearing FMODE_NOCMTIME
      nfsd: do I/O under a delegation stateid through the delegation's file
      nfsd: publish complete CB_GETATTR samples by generation
      nfsd: recall a timestamp delegation before its holder's plain time set
      nfsd: count a timestamp delegation the holder wrote through as modified
      selftests/nfsd: test timestamp delegations as a local process sees them

 fs/nfsd/filecache.c                              |  18 +-
 fs/nfsd/filecache.h                              |   2 +-
 fs/nfsd/nfs4callback.c                           |  42 +-
 fs/nfsd/nfs4proc.c                               | 193 +++++++-
 fs/nfsd/nfs4state.c                              | 600 +++++++++++++++++++----
 fs/nfsd/nfs4xdr.c                                |  20 +-
 fs/nfsd/nfsctl.c                                 |  43 +-
 fs/nfsd/state.h                                  |  67 ++-
 tools/testing/selftests/nfsd/Makefile            |   3 +
 tools/testing/selftests/nfsd/config              |   5 +
 tools/testing/selftests/nfsd/nfsd_deleg_times.sh | 312 ++++++++++++
 11 files changed, 1146 insertions(+), 159 deletions(-)
---
base-commit: 70b4a5412c602c818fd56003d094a852d819a629
change-id: 20261215-delegts-wt-e6724e3641ea

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

