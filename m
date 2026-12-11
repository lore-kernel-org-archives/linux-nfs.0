Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000495;
	b=PjkwYDJ7BWGd7MfrMK1z0SNtF7Nea0QXxVO5S+48txET2HUJTsqFrj0dmf/r88HMHQRQ
	 b8iMt5n9/AMN4YUpNaVCD7pojV79QBtXuCDXGZkJLhhFRNDBpXfeITZTnH4xf3MTJEaYQ
	 OqKCFigkLwJXvJ98hnXu/7vdF+vO2Aj7qY0s9ZFPMDd7LfFl5/pJrS/aC0a8UyOkwUSsN
	 yA1qef8j+06NX3gRuX6aElCcwu/UyZqZr0P33mjk9zX+izkPRwlutaUq6g0x7pDhdI4su
	 WkihsPYBdUf7ARG52YNvy+Vsl7zo9Q6ftWdWnoqxJqPZVTFhEgEhV3YkXxoGXyyYONw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000495;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ra3DV0G+VN8xDDRkA3PHxl4Qhmlo0zZL4bLoDc/ZdvM=;
	b=FBz3nQqtJAdg8bZZXwD1rrHu27679h6aojDaEPmiOXxrNAImqY1t/IeAK2Gu3JMoWwCL
	 N/bI3V70SVijMXclNPtrOzDxX/JNhl6MeJPTKcejO2Fx/7A92M6NqNwBztIPE8xM7qhaK
	 h+SfdIqcXQL15Sy1bSB0s5jLwhC/FLX3L7bffjDHkFJj/3TIzAbiF9imLgSKGZiDy277I
	 PJeWChEbv2szKpd7uUyUUyaXrbFX5TkeZg6ER4qwYfnPIrmQnzURC48HuR4dvQO4XMNnC
	 OzaLbiQcIi4qcTeqEdhMxDIUt5T5M7um3I9dU4fpJtn+iJ8UIOr+Tk09zAMB/Kkn1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYPUFPSQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B28606A31D;
	Fri, 11 Dec 2026 14:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYPUFPSQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E0D1F01563;
	Fri, 11 Dec 2026 14:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000495;
	bh=ra3DV0G+VN8xDDRkA3PHxl4Qhmlo0zZL4bLoDc/ZdvM=;
	h=From:Subject:Date:To:Cc;
	b=GYPUFPSQ6c2l2s6s6SoeZcDoB2faeKHxwikfzVUvEShwla2OvoAcrEH3dij20iwC3
	 AnaZ90z3mEf5RnrEdWA0X6vQttkz3zj4Qq/nCUzLm5Pc+62SkvPSz7rbaSsPN0UMgD
	 j+qH56yAVcbymwDKblyKI2OAHVrcB40Xxl/1Vg4c6RE2+73+BGhnvWIeXaCh4rCJO1
	 GAmmD22DFs/q9J5b6IahqlZmA/MAFKg47WXolU65g+nbI+N6RwvQiGKElC8aC6oVAE
	 WvxEYivXkoQHRMNde7Xniw6J58tqxIawyZzESwIWnjiWxYCSWfgemFAZqs8vLUUXdl
	 ib8P8RjA5mmuw==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH net-next v4 00/10] Deliver TLS session tags to upper-layer
 consumers (NFSD)
Date: Fri, 11 Dec 2026 09:48:01 -0500
Message-Id: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23P307DIBQG8FdZuJYJFNbVq72H8YI/py3ageEgm
 Vn67lIWjcZdHs7Hj48rQUgekDztriRB8ehjqIN82BE76zAB9a7ORDBxYIoLmhekCLjlaNYT0sE
 xJoU6dqOUpF57TzD6SyOfSYBMA1wyeblt8MO8gs2buGWNRqAm6WDn7eg7/XjWPmz72WOO6bO1K
 7yJrUit8r9I4ZRR2RvH3SCdUuIUk7YL7G08t/eL+BE4v/eVIqqg1bHXijnoR3t6gxRg2cc03YT
 ut9DdEboqDFz0fDhI6wz7I6zr+gV3OaFVcQEAAA==
X-Change-ID: 20260512-tls-session-tags-9d0042583f44
To: Donald Hunter <donald.hunter@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Sabrina Dubroca <sd@queasysnail.net>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org, 
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>, 
 Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=7617; i=cel@kernel.org;
 h=from:subject:message-id; bh=v/nEHbBbHHFmhfdu2FECy7TQkB4hpimPMfaySAasRLw=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHA0lLxsmo1RIhl0mB0QvD8RG7j4qLk/mDHMbC
 Dj+9ISJC06JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxwNJQAKCRAzarMzb2Z/
 l9brD/9K+BwW4WB6ionzVCQwLPaKGyNMHKy3s5SQ9iWYWusoII9oIDbgM6EhKYi9PDdIAGvfB/h
 j9cGrmR6n+wpd/bMwCqwlEvcwNbLCo+Kb1tcF3OH7y+/v88uZY3eetlXGQA7AVs/6p0QdJaqz58
 zXHjCeOLNdSMHNacL46pUyxupEaJjky2sDO969YPebLcidbHTOYfSbk4wT/iuXOScf0r8aj3ict
 MfG1Q3DOh9zkj6wSs7Ff3y2NyQgOjbDt8t93hRlkPWsqd/RtPFhVKvATqmgME7RIjd3oi3dVGGV
 oRqC2pAQEHATvH1prdQezqSbEauaPW5V4C6pQsdOoMGMtGDIiXb28gK22XWHq8BZ98z5SWwhgqN
 Nauaec7/3T7RqkBCr4+U6JyMIHcQoTW0p8e+pya2TNsnL2kpIXzujfZOl4ftUW61fEUVZgPZdlR
 B7jtH1F/EJTHmyIilSPf6Pb/4ZPfraP3c/VqEjwgEWvcUP0mfWY5p8OARCFuKTGOpFNWvFBlC9y
 wyjoiCIdsqj4ZdrsA2CwF/9Jn22iF3SLWfwFZFQ+4s/gNoegk8dAjEP+b8zXP7444NnBEHL3CHk
 +wKIpEneEg2Ne2VFaQBmOkJ9rMtX12u0CYzIeT9XF8wT7rGxopNB9g/HTb60b7PF6un2uZaXRwW
 69fVMEIl5WTE1lg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

NFSD controls remote access to its exports today by IP address and
hostname. Neither of these are cryptographically secure. For
instance, a MitM can replace the response to a server's plaintext
DNS query. As a result, a malicious NFS client can pretend to be a
client whose hostname matches one that has access to exports it
would otherwise be denied access to.

So instead, we want access-control decisions to be based on
cryptographically-vetted objects such as TLS peer-certificates.
In-kernel x.509 parsing would duplicate work mature userspace
libraries already do, so tlshd should evaluate peer certificates
in user space and pass those results to the kernel.

The certificates are evaluated against admin-defined policy, such
as whether the certificate's Issuer matches a particular string.
tlshd then marks NFS TLS sessions with those policy matches. Admins
also provide a set of tag names on each NFSD export (allow_tags).
A tag thus works like a group membership. Each session carries the
tags its peer certificate earned, and each export lists the tags it
admits.

The kernel then only intersects the two tag sets. It treats each tag
as an opaque string, and does not know what the tag means or why a
session or export carries it.

When an export has an allow_tags list, NFSD grants access only if
the session's tags intersect that list. Computing the intersection
is quick and completely separate from the details of parsing x.509
certificates.

A yet-to-be-posted patch series introduces tag set support to the
exportfs command in nfs-utils. tlshd 1.5.0, current as of this
writing, already implements TLS session tagging.

Still possibly in plan:

- Rename tags as "group memberships" in the tlshd and exportfs
  documentation, since that is the term PAC, SSH and AWS deployments
  use.

- Pin the string format in the uAPI by specifying a character set,
  maximum length and the existing cap, with any other format rejected
  at the DONE downcall. Optionally, reserve a prefix: namespace so other
  upper-layer protocols (NVMe) can't collide with NFS tags.

---
Changes in v4:
- Rename stringset_intersection() to stringset_intersects() (sashiko).
- Leave an allocated dest untouched in stringset_copy() (sashiko).
- Fix the stringset_add() kernel-doc on a repeated pointer (sashiko).
- Check exact results in three stringset KUnit cases (sashiko).
- Pass session tags through the completion-gate KUnit case (sashiko).
- Add a doc entry for the max-session-tags attribute (sashiko).
- Change max-session-tags from u32 to uint (sashiko).
- Document that memory pressure can drop the whole tag set (sashiko).
- Explain why a failed tag copy closes the connection (sashiko).
- Link to v3: https://patch.msgid.link/20261113-tls-session-tags-v3-0-91271964cdb0@kernel.org

Changes in v3:
- Replace the sloppy cover letter.
- Avoid a double free in the stringset capacity KUnit case (sashiko).
- Add list markers to the stringset kernel-doc Return: lists (sashiko).
- Move the duplicate session-tag KUnit changes into patch 5 (sashiko).
- Link to v2: https://patch.msgid.link/20261112-tls-session-tags-v2-0-a587a50de7fc@kernel.org

Changes in v2:
- Drop v1's 1/9, sent ahead of the set per Jeff and now merged.
- Adopt the pinned hr_file/fput lifetime model.
- Adapt to the errno-valued handshake status (hp_done takes int).
- Rename "tagset" to "stringset" throughout (Hannes)
- Warn and return false when a query precedes stringset_finalize().
- Add a patch with KUnit tests for stringset.
- Split the hp_done session-tags argument into its own patch.
- Collect the session tags before taking the completion gate.
- Pass ownership of the tag set to handshake_finish_complete().
- Add handshake_session_tag_len(), shared with the NFSD parser.
- Add KUnit tests for session-tag collection.
- Check the file reference count in the completion-gate KUnit case.
- Rename the ACCEPT cap attribute MAX_TAGS to MAX_SESSION_TAGS.
- Publish the saved tags with smp_wmb() and test_bit_acquire().
- Deny a tagged export on the non-mTLS arms of check_xprtsec_policy().
- Extract nfsd_nl_parse_allow_tags() from the netlink export parser.
- Build stringset only when a consumer selects CONFIG_STRINGSET.
- Free the session tags as soon as hp_done() returns.
- Report a rejected session tag or allow-tag through the extack.
- Show allow_tags in /proc/fs/nfsd/exports.
- Record the client address and XID in nfsd_export_tags_denied.
- Link to v1: https://patch.msgid.link/20260605-tls-session-tags-v1-0-47bd1d94d552@oracle.com

---
Chuck Lever (10):
      handshake: Add tags to "done" downcall
      lib: Add a "stringset" data structure
      lib: Add KUnit tests for the stringset data structure
      handshake: Add a session-tags argument to the TLS done callback
      handshake: Pick up session tags passed during the DONE downcall
      handshake: Add a kunit test for the completion gate
      handshake: Advertise the session-tag cap to user space
      SUNRPC: Copy the TLS session tags when they are available
      NFSD: Implement export tagging
      NFSD: Add allow_tags to the netlink export interface

 Documentation/core-api/index.rst           |   1 +
 Documentation/core-api/stringset.rst       | 243 ++++++++++++++++++++++
 Documentation/netlink/specs/handshake.yaml |  23 +++
 Documentation/netlink/specs/nfsd.yaml      |  10 +
 Documentation/networking/tls-handshake.rst |  62 +++++-
 MAINTAINERS                                |   8 +
 drivers/nvme/host/tcp.c                    |   3 +-
 drivers/nvme/target/tcp.c                  |   3 +-
 fs/nfsd/Kconfig                            |   1 +
 fs/nfsd/export.c                           | 194 +++++++++++++++++-
 fs/nfsd/export.h                           |   9 +
 fs/nfsd/netlink.c                          |   4 +-
 fs/nfsd/netlink.h                          |   3 +-
 fs/nfsd/trace.h                            |  27 +++
 include/linux/stringset.h                  | 191 +++++++++++++++++
 include/linux/sunrpc/svc_xprt.h            |   7 +-
 include/net/handshake.h                    |  50 ++++-
 include/uapi/linux/handshake.h             |   4 +
 include/uapi/linux/nfsd_netlink.h          |   1 +
 lib/Kconfig                                |  12 ++
 lib/Kconfig.debug                          |   6 +
 lib/Makefile                               |   1 +
 lib/stringset.c                            | 191 +++++++++++++++++
 lib/tests/Makefile                         |   1 +
 lib/tests/stringset_kunit.c                | 317 +++++++++++++++++++++++++++++
 net/Kconfig                                |   1 +
 net/handshake/genl.c                       |   5 +-
 net/handshake/handshake-test.c             | 316 ++++++++++++++++++++++++++++
 net/handshake/handshake.h                  |   9 +
 net/handshake/netlink.c                    | 110 +++++++++-
 net/handshake/request.c                    |  61 +++++-
 net/handshake/tlshd.c                      |  10 +-
 net/sunrpc/Kconfig                         |   1 +
 net/sunrpc/svc_xprt.c                      |  11 +-
 net/sunrpc/svcauth_unix.c                  |  14 +-
 net/sunrpc/svcsock.c                       |  63 +++++-
 net/sunrpc/xprtsock.c                      |   4 +-
 tools/net/ynl/Makefile.deps                |   3 +-
 38 files changed, 1934 insertions(+), 46 deletions(-)
---
base-commit: 9cecd5856d2c3dae5f6b1b0b45fabdbf4ed256e2
change-id: 20260512-tls-session-tags-9d0042583f44

Best regards,
--  
Chuck Lever <cel@kernel.org>

