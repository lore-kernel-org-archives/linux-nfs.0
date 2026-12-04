Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390093;
	b=hviUHcRkprea8tqWqMAa2zM4UCBw91jj/s13qBvyXxRnqjXOwD/g9fJPqSyjgU5o02PH
	 yA19V6YbLO9e/Wy1GzHXLMae0R/1DQQvbH14CAjmGhuJpBnF/YrdKDWsQQw2OnUYd+GKB
	 OTEAgWkq0gNGD7Z9iGN2RQeFDUZsTM6hl5+SpRjK2XLVuGLU/AOfyRD+78x7fW6WHucfZ
	 JB252rCYxGpIVDVVwTolQONq6RJjz1ZTg66OJP1fzmveC9HcsHQDR7BUS0EMXg97yaaeA
	 USxHf+odmSuWYS/qobUeHpziIQLl8xOPh7oBYLc7W5dxCDW87ES6j949S+INZvlYGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390093;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+yoV4gd2JOJTL+FueboV5roS7qxx3pvxkDnvzb7HXxU=;
	b=IHYAb6AnlTVJi7nvj3sEBIgpzVyLHpLdtbejnfH9xjff/Nxi0+1mulIl2k12zGYg6WvV
	 wWK4RTZZ9uKmrMFhnWJmr9enzNuOzkrq2Z4pojRRaupygdPblPdrLJk1zM4HGjGaNyDvy
	 Kubc5MXDgGdCON5wc1U4FpD/sj5azpQzKEAZ3cocGiAanfUClDgRyhqvyg2b6Iy1PWXHN
	 SeFW0tvvm5GZrHBIp1ZiNJ6Rp799pAm1DEOtKb584kckHZ/pYsr/9yWc13sFcf5tkka7b
	 mbNIt+BBmyJSbn3XtQ4yI/xACwkNRbTeHmQinT12alA9FBAJSGA8MI9JnyBYCTEapxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APD92fwI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038EB606A322;
	Fri,  4 Dec 2026 13:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APD92fwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131BF1F00931;
	Fri,  4 Dec 2026 13:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390092;
	bh=+yoV4gd2JOJTL+FueboV5roS7qxx3pvxkDnvzb7HXxU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=APD92fwIZyhxqwNMHaNLIpbkWZZxJmsXScsGrKPAcCjVrf8n6XTefT4J/rPZa97wV
	 feEO+QBs+erwFZB11D3RUX0ZYezY5JMbp9aSB/2bFPLl2ioMMozT3of5OwBJqzFjtU
	 C6FNnFUGLHOr2GOGJhbquQkrqHvtwUaVMZFf7s1qSb4JGhu9o/QCXyyaYR9uB9tX1l
	 rkcFDE2I8+NRaxxCE++JThodv+GvYXHxXcGroIkbTsjOJLJF27h2Akym+58pySWQov
	 YDOeK2BNRLXZwyrOXpLaTi3oNrE+zQKnaLKQH+wxpDhsOOGc/nZUS3UipgmomvLmEP
	 oEUlkL7R+wV7Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 04 Dec 2026 08:14:19 -0500
Subject: [PATCH 5/6] NFS: document write congestion control and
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
Message-Id: <20261204-nfs-write-congestion-v1-5-f06cdcd58192@kernel.org>
References: <20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org>
In-Reply-To: <20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3702; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=K16FYPUxa5spECWxGJ045EWVde+p8eH/iGfBiEXiAxw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrErzFDwo1sk63nq9oIgwAYcHNXjSOZschUf4gP
 hH4VLy0iHeJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxK8xQAKCRAADmhBGVaC
 FUPBD/9iWmXMH1oGsWVQqwNrGcgWk46zQ3l8mit1FSWuEGLThhFNzmDspjIoA9YaboupwCUhNS5
 kb1jfPGzJA2jx98ZYiHq21K3CMBis3+8Ht5JMH2JkUe2RaE7aXzdEJq4FBdimAOyPuxxEZ2fYPM
 7+ChcOcDPUi8DNTRNTl6Fz8shzKse7k/1bFj1xQz3KkFlp/UGw3hDZxinZsYC+0mt6oj74oQyIu
 8c8pOkCM94FiMQP1yS9oXmqAGr/uZKoDqK5QX59h7EUu/Whu/j7NV9gBcC2qEuetGKOPzqPfO77
 myfaMMLRGtRiSZSPWVu3Ae3sfsfTeZBEOlFdZ0A5rCNpY2oOzPaB7PpBGpBAokC4kupBrIs5K71
 65kERpEyKF/uowOXbC/SSF0KohZmmOAcy9CRjkSNXQskYPQTINr+oeLrlo9s/Z/0/KhB1nhJX9j
 FiX9YKcnb+JuUt5VCyDq+iSIqpUCFqnItNeeO3yD8ySqUj4QW1WskG8aCDeHO5CWxpOW02e/sAD
 8vmnZWrfEbp5lVn4gEeuB5mkijP8Jv7AHwt91MfP0L18t6hQntYVEBvVll1Hgm95Dgo8horvWbU
 V+UXj5wcazQtXIAr4T+U7UZno8WSJGcZSUk/QL1x2IQeP6n4F7ixCEaZsuvRzCJfiYQKPoCl7db
 SMe01+bUNuhln8A==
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
what isn't, which mounts share a limit, how it applies to pNFS data
servers, and the limits of per-data-server isolation when background
writeback for a mount runs in a single flusher thread.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 36760685dd34..15dada7c454c 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -60,6 +60,48 @@ containers unless it is overridden by a value written to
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
+bytes in WRITE requests that have been sent to the server and not yet
+completed. Once that count exceeds the limit, the client instance is
+marked congested, and a process writing back dirty data to it waits
+after its next WRITE until the count falls to three quarters of the
+limit. This applies to writeback by the flusher threads as well as to
+fsync(), close() and sync(). Writes queued in the client but not yet
+sent are not counted, and O_DIRECT writes are neither counted nor
+throttled. A value of 0 makes each writer wait after every WRITE until
+all WRITEs in flight to that server have completed.
+
+All mounts of one server that use the same NFS version and minor
+version, transport protocol, network namespace and transport security
+policy share a client instance, and therefore one limit. Mounts that
+differ in any of these get separate instances and separate limits.
+
+With pNFS, each data server has its own client instance and its own
+limit, separate from the metadata server's, and a writer waits only when
+its own WRITE goes to a congested server. The data in flight to all
+servers together can therefore reach the limit times the number of
+servers: nfs_congestion_kb bounds the queue to each server, not the
+total memory under writeback, which is still bounded by the VM's dirty
+limits. A server that acts as both metadata server and data server for
+a client gets two limits, because a client instance is never shared
+between the two roles. Writes through the block and SCSI layouts go
+directly to block devices and are not counted.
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

