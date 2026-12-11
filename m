Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998025;
	b=Sy77lW4J3MMEIdPZgYYxqChXbnYf6RMcHQuin5O90VeapckUKsCMqexfd0wmB1bVP55C
	 cgPezfckavU/MHnljZ8FhcdlOxh1D/ExowHgEEQlqVsStR4WToNo7EowBCYMi4hBhVady
	 CVHr5smqsswzYJVm+256rcWIouC1qI6D67DXXApuGr+tfAnTVtFYZj4CL8sxJ4UJgR6YJ
	 qPsGCQEDFgN3lK2tc6VW8ozPcFcxYe7NSOkhce9ktA4F9Nqn2ElIGr0X9SDEUFvWkd4rI
	 xHbQ0kGKk7MIOmxQImf+RxuYlgnE9pEIhJjn39KylW5o2EW2Vin2zuyBC0SuBcXzj7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998025;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uLPEzOBDTQ3U0Be3VDvRJ70QYvZ4stmaO9qbDm+slao=;
	b=zqVDKmyQTd8dynuhy4qyV1gYDkhyenLc8YHBa07vH3Lb0TMQ5WIxdkXTCJEEaMSKa7b+
	 yEmAOFPWsCY06Am9Xik/8OoKTGVYlxO0AJUk2YNZuUKX114WSLzMEXAU8uvZY3ZsanoBx
	 BEpzGXsGCR1x0hh1LYIS8+SFITWJLFNmXY+9cPkFLTZc+L5T9zE7R+STcNa3/A2OnRor+
	 eL6ZyhSTgxEPyDkSVruOnGHhvcIkBRiZrz2eRcMmobqLwuYyclBXVBwAAsyYB1PzG71kJ
	 lsHdWRXGO31o51S7zPL2gSZBL8pwTvgZRabzjEnntlJX2cc5y3uVRoxOg/KpPNx8YLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0mfnDPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC64606A33C;
	Fri, 11 Dec 2026 14:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0mfnDPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 574641F00A1F;
	Fri, 11 Dec 2026 14:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998025;
	bh=uLPEzOBDTQ3U0Be3VDvRJ70QYvZ4stmaO9qbDm+slao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a0mfnDPZByw26csYvsS7yNOGGl1LHBVLYHWEcsltFwhzJO7wIz/csz08CPVPz81fn
	 n11ezT/TFNFBkCwxuhB2yMPuaL9yhI20or9QgHHpxMxEk3d2huIKHN6KCFBeSvXPvA
	 BAEyOH6ENhnW35Fy2ooJb1vVS9BVtpc6YhxUZc580k/qVLiM39CSQb1Jo5U+ZXylZI
	 wSkxXHorSV280zLeiD0jUaMQVL7BmLwaieZkTJA0f8ds2ogRTvEKEsRcB/iXzZaNNU
	 v2TLuMGMtEE0BYr5cYvGc6J6id2IcKuZW2UYIXj/2S3vWQ0Tvoe/OEy5qfnI6tIVqd
	 jwhg66Fo/WTMA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:14 -0500
Subject: [PATCH v2 08/23] NFS: document write congestion control and
 nfs_congestion_kb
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
Message-Id: <20261211-nfs-write-congestion-v2-8-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5671; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=1283nvREAuKqZJBH8IzxLYpLaHZh1yqFfjGerXPsjqo=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN7Gje/4p/sefkNlvBCy4fokH4sWfUDFmmB/
 Pr1A/MYh/2JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDewAKCRAADmhBGVaC
 Fc7CD/9k/2a3C9PobVpJpmpxeDw1D9KtX6ysb5+dFTHoQUVu+rNCTeoJY1F08eF4iStvxKX03Q2
 KGIRUdGhJJy1SEXiRVRQDwOgmYLYJn5bZgKoWO8MR2eRPHokqfmfYGH/UT6G3ODuzUfwZvQaNCU
 pb86ceNRdeYtNVJwM91OI1A6ahg5wvvgXVUzoDJKYSKuyF/+u1B/4roSDpEhCu5UgHoUbpD8BCW
 iG2mEiq0jS+WTGTdgfDDwVho37aG0QQMPjW2CctFXGLP6udYfTLk3YEXrlmAINhENoO5aNvn5Vh
 uUa692qRIQ516rKjrGUQtA+Tn6ALG35j+SY8tHoEXAbXY9URumuPY9vuYdEUPYAUDkFdbnxLwfc
 Q5C5yHXe1tQD9CfETuwZ060UtoKjJp3f4t5Hwz6gXQ8ngrI1qyZJQBrEScYPGRDmiCwDVB1ZpAr
 XViJvvcmr0niteYJOdS94l7+B+rmvTnz6Mn7nXaEFQoJ0lBCOPdXteIfTgDgORBvkAdEm8aFviZ
 wf4/23mnYFHXzWHhLaVAelXUz2E+6zW3ktuyy0E/K++fHfPUS+khbaRWaMa9EiSBXyHmJ8uKKm7
 9dETnndoYmh0361bsuoi3ZxmQ+9DqUdnvsH/r9yzmkI0pzMm0f4cWRV5fqAk5eTHo3rmfCSI7kF
 j+Q/+wXybAzuA8Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfs_congestion_kb has never been documented, and the previous patches
changed what it means. It used to bound the number of pages under
writeback per mount, which made it a bound on memory pinned by NFS
writeback. It now bounds the bytes in WRITE RPCs outstanding to each
nfs_client, and each pNFS data server has its own nfs_client. With
pNFS the total in flight can reach (number of data servers) times the
limit, so the sysctl now sets a per-server queue depth; the VM's dirty
limits still bound the total.

Describe the limit in the NFS client admin guide: what is counted and
what isn't, which mounts share a limit, how a soft mount that shares a
client with a hard mount can wait on the hard mount's WRITEs during an
outage, how the limit applies to pNFS data servers, and the limits of
per-data-server isolation when background writeback for a mount runs
in a single flusher thread.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst | 69 ++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 36760685dd34..f3d921c4bb4d 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -60,6 +60,75 @@ containers unless it is overridden by a value written to
 namespace of the process which writes.
 
 
+Write congestion control
+========================
+
+The NFS client limits how much buffered write data it has in flight to a
+server. The limit is set in /proc/sys/fs/nfs/nfs_congestion_kb. By
+default it scales with the square root of system memory, capped at
+256 MB.
+
+The limit applies to each NFS client instance separately, and counts the
+bytes in WRITE requests that have been submitted to the server and not
+yet completed, including WRITEs still waiting for a transport slot and
+WRITEs handled locally by LOCALIO. Once that count exceeds the limit,
+the client instance is marked congested, and a process writing back
+dirty data to it waits after its next WRITE until the count falls to
+three quarters of the limit. This applies to writeback by the flusher
+threads as well as to fsync(), close() and sync(). Data that the client
+is still gathering into a WRITE is not counted, and O_DIRECT writes are
+neither counted nor throttled. Writeback of a single page that the
+client starts itself, for example before it reads the page, writes to
+it through another open file, or releases it, is counted but never
+waits. A value of 0 makes each writer wait after every WRITE until all
+WRITEs in flight to that server have completed. If one folio of the
+page cache needs several WRITEs, because it is larger than wsize, the
+writer waits only after the last of them. fsync(), close() and sync()
+don't wait after the last WRITE they send, since they go on to wait for
+their own WRITEs instead, but they can wait just before it, if that
+WRITE finishes a folio whose earlier WRITEs found the server congested.
+
+All mounts of one server that use the same server address, NFS version
+and minor version, transport protocol, network namespace and transport
+security settings, including any TLS credentials, share a client
+instance, and therefore one limit. Mounts that differ in any of these
+get separate instances and separate limits, with one exception: with
+NFSv4, mounts in one network namespace that use the same minor version
+share one client instance whenever the client finds that they lead to
+the same server (trunking), even if their server addresses, transport
+protocols or transport security settings differ.
+
+Mounts that share a client instance share its congestion state, even if
+their other mount options differ. In particular, a "soft" mount can
+share a client instance with a "hard" mount of the same server. If the
+server stops responding, the hard mount's WRITEs are retried
+indefinitely and keep the count above the limit. Writers on the soft
+mount then wait for that congestion to clear, even after their own
+WRITEs have timed out, unless they receive a fatal signal. A soft mount
+gets its own limit only if it differs from the hard mount in one of the
+ways listed above. With NFSv4, a different server address, transport
+protocol or transport security setting is not enough, since trunking
+joins mounts of the same server however they reach it.
+
+With pNFS, each data server normally has its own client instance and its
+own limit, separate from the metadata server's, and a writer waits only
+when its own WRITE goes to a congested server. The data in flight to all
+servers together can therefore reach the limit times the number of
+servers: nfs_congestion_kb bounds the queue to each server, not the
+total memory under writeback, which is still bounded by the VM's dirty
+limits. An NFSv4.1 data server can share a client instance with a mount
+of the same server, including the metadata server itself, when the
+address and the other settings above match. The two then share one
+limit. Writes through the block and SCSI layouts go directly to block
+devices and are not counted.
+
+Background writeback for a mount runs in one flusher thread, and the
+files layout stripes the WRITEs for a file across its data servers in
+turn. A slow data server can therefore still stall background writeback
+for the whole mount. Data servers are isolated from each other only for
+independent writers, such as fsync() of separate files.
+
+
 The DNS resolver
 ================
 

-- 
2.56.1

