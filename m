Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598003;
	b=KY59vd23IHm7cvBhN7A0gUFKt5+5n6x24RqzorhNwPe7M7HQ86OlGXPZF88fyFbk6hPT
	 HkWFkjFNuFC2o8RvKcpJBhr/wBxtF3oiBT/bhw2dXNUHe7/5dkeNKhLAg7y9/nZfqaCFA
	 7bF/JEpS78fb7Vd1TYHlv3qElu8YCyM4Mi9I6YLNMd/IAyi4B8ibAdZcbs2qfTuOci019
	 UCbA51G69NcwWZCHJLIolwkpxOH0Hrlem5OK8IzKgo6o52lNUL1Wx9kJAhUom5cokMRF3
	 X6tQl7FM4/aRRvvibL/onRUcRc4G6xXcV48yO4bilEImwtVKVLnVKe+4zFITGjnmmvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598003;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SOUpgKs311tXavvxH/QXcTbEJ0i8dAOsEMKlU9meNVQ=;
	b=Qj6Us+MH49pqR/LevEVjZ8ZpwgKdhL/5D33NY2WKaiZnv8pR50r7WK80uw5+5bDGU7n2
	 U5Pl7gA5B1uNfL5A6Zmps0316uDMcbZnthsgnHemRWcjEgQVYXWGTFi6mF4bj05Qu/c1g
	 JtVTCkgtwy4v22foiyupk6cpqUbCsNX2qZPSKfq8ptXxqH7rTQxLmoiL9zm/m6s4Kmf1Q
	 bfnka1LGVr5rghZvsK7BdVslWSqvNlpOu76Tt0shU8OrbfLW67RPQY83ewHl8iCFuYSNS
	 Bt7BH/KwSSRmdF1ssUCWEieZK5UgQ0WQDHvawQO2nsZpjSoK7OxVyfVTYoriWx+p2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bN2i15oI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95C9606A6A5;
	Fri, 18 Dec 2026 12:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bN2i15oI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B656C1F008B4;
	Fri, 18 Dec 2026 12:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598003;
	bh=SOUpgKs311tXavvxH/QXcTbEJ0i8dAOsEMKlU9meNVQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bN2i15oIbfplbmVDnGT6i2AH8M7FJRYnK55UIekJVKnKmyoH6q2cokMlDjubNN5rT
	 K4LE16dcYC+s5pdOSdGk/g81hS0wv6jbYwv8B28Am8urJCC60ARRgn1LFY6niZsR+0
	 NiHufpfFkP5ADfD1UHpCDDx0zA1XO/2GaKiUSGGQsu56iLJbo2u8N+oOpQQMg32C1c
	 PIW5VX6YZAHNKWEL0Ikjy85q3W5dojVwyFpTrd8tVDy6KJv65RgS+UXWQpFf/eCm/0
	 S7icrB0k5D/PwYOGxa3inz2zAJ8yllD0Y7yfuonMCw0X+dTWzy/l8RHsCPY7hAbTyO
	 LpzKk5XaftP0A==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:16 -0500
Subject: [PATCH v3 07/26] NFS: document write congestion control and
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
Message-Id: <20261218-nfs-write-congestion-v3-7-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6325; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=1Lkyi4Kp30mbPOcijXWjJMpiIdf+uOHckOSy57qaVcA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSslah93NLZP2PalGeFy7konZq+0UkgLv+bB0
 sGvu6kqeGGJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJQAKCRAADmhBGVaC
 FT2WD/9G/jGYW+YaKHVB1OcmhnOUf9hchRl911ME5dHWOVUPjH7t6yJVSFkOLr4xbXSVkodsMz2
 BDOiVR5yxTRTHZ3i2MfMSb+XkT2tbsZP4LwVjvuVXkcvrGT1oYN0UcMbdmrVbjf/NNnS44L36yZ
 1YWe7qGV8wkVIB1Mtt2wucg6cBSMTGpCJGaWP8U1YjUNRX4yOW+T2fY4RmnHbSLWYrXXpDetbBD
 FLuQg5OEuGwlgqsUTofHG5LH8lwyIawiteZ+9xQ7V1sZGJhTTL+lfoyWERsoj7HwyFHN0e6OBAA
 SFiiREi9M+eA3TeUcYRiFYm0xVEQWj02PNqaU4bPiUqsFE0fdRjhRTKVkBquXQUJivSFYTgIBxV
 oik2lEKwSBnWQKzEGTzDSgNR0HC75pfJK5VtCUqDHf/xvoSrbgMnpoilGU86dbpKx27GtPu3uDs
 fBkWDekjimRmXqEh7TQ5iVl0Y0+HK2vKgyD7Poy4/awTyl2DjxRj9nFhWTNLbOZtc+K5yXR5JkK
 iaQZnIXH3v0T3S2GOySsKI+NgtWVqNbbjdhZ4RFgcfgFTEnHVhZzMWGjz7MVuazP7y67Pp/3wgB
 qVtu2no2HCVti3ge+wrpnUkFy+A0kyKW84XPF4HYO4r/02ZRicu6OxEOM6qaqzyO2flzi53Q3wr
 ajmXPSlHDV1yf1w==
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

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 36760685dd34..479e34e5bc5d 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -60,6 +60,83 @@ containers unless it is overridden by a value written to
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
+On a mount with write=eager, write() starts writeback of the data it
+wrote and does not wait for it, so that writeback waits after its last
+WRITE as well. On such a mount, fsync() and close() do too, if they send
+any WRITEs. Since integrity writeback sends its last WRITE without
+waiting, enough fsync() callers writing small files can keep a server
+congested, so fsync(), close() and sync(), and write() on a write=eager
+mount, wait at most a second at a time before they send another WRITE.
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
+indefinitely and keep the count above the limit. A writer on the soft
+mount therefore waits for congestion to clear only as long as one of its
+own requests takes to time out, as set by timeo and retrans, and then
+sends its next WRITE, which times out in turn and reports the error. A
+soft mount gets its own limit only if it differs from the hard mount in
+one of the ways listed above. With NFSv4, a different server address,
+transport protocol or transport security setting is not enough, since
+trunking joins mounts of the same server however they reach it.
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

