Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562020;
	b=gASOk45KRDKbQyn/8YZ8Bp2wK91lVmB8AinWVFBD9hyeZ12bOv4H5/3Enrhz/vgvO8BD
	 JUdrML8iiYv6hDWzV6AJo9SyI+0/pm6QN90H4x4V3Zry5TBfTrHJbT19uEyWmkB/9bkKK
	 ZhFDi/X/B2YIo4Uyxc8o02at/1EVe0jAYCEt98rutVwyb0Tb7SLP7NCzlqb7hjEuWiE2e
	 WiTYAUHUcZbagVSWsbUpZFTAO46VrdZm6fRk1O3aSimOmHf0QWOwxxBqYtvRepB/eWW6/
	 foXr1FMpdHYNokfrEjI46sgCHgBmwoCVhIgjLKOxAbjFDC0TxVKplerVRYxcZy/xkTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aKVoHai3rQvA2mkdc3Wbf4T3q4s/rstCELYIn65R8Xs=;
	b=YF5Gc7i7bg9qbavMqFHcRgUj6Otl+RYhOcDkHw7xX4bzf7F9ZpSDSEWK5Pc9oM8ieG94
	 n9IdUXGdjaftcDgAzWb2vDibxVr/UTP81tYhQcgvQF71wIGqsYLCMwjPJ2+z7VbCFO9iO
	 N0R0n0TtN2/GuxTu1qb7FuNrFRh6qD6VUPrBRkfhPFmF4EE50ysNA+4Me52CBQHVVlpj9
	 eDg/H0y4WjijT8J3FiEaSe+U1IgChe52wHGIOGhJuMLuILJH7fWqhIsDoQ8Sq6OlqUOnt
	 VxHqP9rSSJY05J6RXDDHCxJUMKKnJ8FRVxzgVNM0MYrl0UXCu1se1txO3V2e4T+ywxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvHlOKKg;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A658606A682
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A658606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvHlOKKg
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so2555178a91.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562019; x=1799166819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKVoHai3rQvA2mkdc3Wbf4T3q4s/rstCELYIn65R8Xs=;
        b=WvHlOKKgkeIHSy4rStCgyJEgVXwKJIBB7jvcZ3mQscG8ioe0i/VETbA7xzSn0qEQlI
         vbTO2zM9DJoo3Ph7CjMtjr6Symn2DjMbwxuf6H0m06gDR/JuFz11FHxK6tkITXjq1vum
         92BPhkicwjS1t2dwm2TZDGlaeTYJwaT0dzSwDgNIYLJ/7uXlZt4BTRVEDLlHMey6YJoE
         NznnAuHgkXErR62Dk4w/AsAPA7hc/EPr77isvcAhznt/a0AGPuu/9jkR3RW3LsfGv7s5
         x0XBs5pvcEh4T0MeRG7ap96ELnhnsGyvrDlzXiPKtww7DWJ5NEn891Id1MAw68Y5Leeu
         zDLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562019; x=1799166819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aKVoHai3rQvA2mkdc3Wbf4T3q4s/rstCELYIn65R8Xs=;
        b=LVrrGag8jTiPs6Vu+p24RCBeWg0vZG9ciYAPfX5lWKOyK/Zg26x1XXvMj55nNiMBuY
         utSfr1gXTTmFQjwpySKQmfsjEYiS0aAmsCBN00i0/omiG3Euko6cl0QAtcdeqnBJR1RI
         MiBQ8Y5KFmTJZ/VWexJIZ3yJWLK5ErNXysZXXHzXhiGNSCgS+FoZnyF6dejKOD8lrmIz
         FMd9XUheY/iIyeweGqfv3DcM4gpIFSUkYlKSeQXjXnrSwP4zZyQTv6ZQPYk+FC83O7cO
         U6/fJQYxmckJMTyaI0/Gkx67gICG3Xnat4rumq8iNg3Z+QC7A8LK0HL2GMWUlwSWONjH
         M0Wg==
X-Gm-Message-State: AB4q+uGC3z8ngtV16t/aOVpqDxwngjyr0AG9/q+3WHHTaZ+N9rP//zl3
	BorUWuUkM9RQh7w/lKOqv6a+qAnge8W3FX7tkF6iAynKM/L/cGioqzlZsR3G/dfu
X-Gm-Gg: AZFdTZevYQvVJNTXXpj4FZ8LtV+45Lzji5Xf1FwFACo8FdMRavvnl+XZfrYZK9SaVkF
	saOyL5emkAGpwwEkJzbU74jKfkwiuvpzUPpVHS5LowxtGV+Bgc1PQLJrKh3x6lpQQb9k5ab1mjc
	KegEucMwtfiizj5i1fpuElEuxiaLDoWwMAZAArdy7m0phJoXSBSmsXUqmg7Ffa/9NJFAxz2GuLW
	k1wOWzfjzEMAFP4mAhbZ2U+yRkC4u3eKrC0C+erH3BkeWbRSt3ePumYUIiRmm7du5bPqBz0aBVU
	j1j1OfV6oJKtBrHraQ8OZgLoPFeIekPg+v6Kh6hihPw5I7chFInRzaJTJRiByr5F4RSeNgf721l
	/tIoQute5XfNDdpn8C0qi8DyC1JIGm9q61ZZ2oBjQmMUxJnivH7zsng9Gvy4RfjcfMG4jKOGgQq
	UTeEH4W4w087/vYxgdocIIKTnKFOjRfR/57tKvq34mUrWlnvPHIxJt4uo1iXFVKtjE7YbS0gFQO
	bOh8HHdcE311wfWDmeuB5lS8yamVms8cCw4Nom0fTLXTkNXPqSeRzqusMkUEX5vZyMR5v5m6Yq+
	FcnN2GD263w+8fJxW0Yn+2scgcD3kHhx01ysVn4Ule2j2vt2H6FwF8lfL+jv3ZqFv6XYcTkFCOB
	qaCeKKcqzZBBXnaAZGZUSZfaDWxXjMIdFZyuI9rwU8+wyI3U0duEo0a8J/S9OwzEDHD9bLBJLz5
	k=
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr11616729a91.29.1798562018595;
        Tue, 29 Dec 2026 08:33:38 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:38 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 14/14] Documentation: Describe Full Mode Labeled NFS on the server
Date: Wed, 30 Dec 2026 02:32:22 +1000
Message-ID: <20261229163222.2650404-15-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add an admin guide page on setting up Full Mode Labeled NFS on the
server, the LSM policy it needs and its limitations.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |   2 +
 Documentation/admin-guide/nfs/index.rst       |   1 +
 .../admin-guide/nfs/nfs-labeled-nfs.rst       |   2 +-
 .../admin-guide/nfs/nfsd-labeled-nfs.rst      | 208 ++++++++++++++++++
 4 files changed, 212 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 3bc798148b98..26d4bca51bc1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -638,6 +638,7 @@ Kernel parameters
 			   label, so it is for testing only: it needs
 			   CONFIG_SUNRPC_GSS3_LABEL_TESTING and can only be
 			   set at boot or when the module loads.
+			See Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst.
 
 	auth_rpcgss.gss3_trusted_hosts=
 			[NFS] The client hosts the NFS server trusts to
@@ -4443,6 +4444,7 @@ Kernel parameters
 			module, loaded after the LSM's policy.
 			Format: <string>, an LSM context, such as
 			system_u:system_r:nfsd_unlabeled_t:s0 for SELinux
+			See Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst.
 
 	nfsd.inter_copy_offload_enable=
 			[NFSv4.2] When set to 1, the server will support
diff --git a/Documentation/admin-guide/nfs/index.rst b/Documentation/admin-guide/nfs/index.rst
index 66b93ccb6676..fc1892c19665 100644
--- a/Documentation/admin-guide/nfs/index.rst
+++ b/Documentation/admin-guide/nfs/index.rst
@@ -10,6 +10,7 @@ NFS
     nfs-rdma
     nfsd-admin-interfaces
     nfs-labeled-nfs
+    nfsd-labeled-nfs
     nfs-idmapper
     pnfs-block-server
     pnfs-scsi-server
diff --git a/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
index 72029ff1d300..304da2298157 100644
--- a/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
+++ b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
@@ -8,7 +8,7 @@ In Full Mode Labeled NFS (RFC 7204) the NFS server enforces mandatory
 access control (MAC) on each request with its own LSM policy, applied
 to the LSM subject label of the client process the request is made for.
 The client tells the server that label with an RPCSEC_GSSv3 (RFC 7861)
-label assertion.
+label assertion. See nfsd-labeled-nfs.rst for the server side.
 
 
 Mount option
diff --git a/Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst b/Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst
new file mode 100644
index 000000000000..4db7bdcf36ac
--- /dev/null
+++ b/Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst
@@ -0,0 +1,208 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================================
+Full Mode Labeled NFS on the server
+====================================
+
+With Labeled NFS in "Limited Server" mode (RFC 7204), the NFS server
+stores and returns file labels (the NFSv4.2 ``sec_label`` attribute,
+enabled with the ``security_label`` export option), but only the
+client enforces mandatory access control (MAC). In "Full Mode" the
+server enforces it too: it learns the LSM subject label of the client
+process each request is made for, and performs the request as that
+subject, so its own LSM policy decides what the process may do.
+
+The client conveys the subject with an RPCSEC_GSSv3 (RFC 7861) label
+assertion: it asks the server to create a child of its RPCSEC_GSS
+context, bound to the label, and makes the process's requests with the
+child. RPCSEC_GSSv3 needs Kerberos (``sec=krb5i`` or ``sec=krb5p``).
+
+The Linux NFS client asserts labels with the ``gss3label`` mount
+option (see nfs-labeled-nfs.rst, which also covers what happens when
+the client's and the server's policies differ). libnfs supports it too.
+
+
+Which labels to believe
+=======================
+
+A label is only worth believing from a client host trusted to enforce
+it: a user must not be the one to say which subject the user is. With
+RPCSEC_GSSv3 multi-principal authentication the client host makes the
+request on its own context, authenticated with its host key, and
+proves the user's part with the user's context. The child then acts as
+the user, with the label the host asserted. Multi-principal
+authentication needs ``sec=krb5p``.
+
+The ``auth_rpcgss`` module decides which labels to believe:
+
+``gss3_label_policy``
+	0 refuses every label assertion; this is the default. 2 believes
+	a label only with multi-principal authentication from a host
+	listed in ``gss3_trusted_hosts``. 1 believes a label asserted by
+	anyone; any user who can get a Kerberos ticket can then claim any
+	label, so it is only for testing. It needs
+	``CONFIG_SUNRPC_GSS3_LABEL_TESTING``, can only be set when the
+	module loads, and logs a warning when it is.
+
+``gss3_trusted_hosts``
+	The host principals trusted to assert labels, separated by spaces
+	or ``;``. Each entry is ``principal[=label]``, both glob(7)
+	patterns: ``principal`` is matched against the host's Kerberos
+	principal (``name@REALM``) and ``label`` against the label it
+	asserts. Without ``=label`` the host may assert any label.
+
+	The principal is matched as the server's GSS daemon reports it.
+	gss-proxy, which current distributions use, reports
+	``name@REALM``. The legacy ``rpc.svcgssd`` reports a host-based
+	principal such as ``nfs/web1.example.com@EXAMPLE.COM`` as
+	``nfs@web1.example.com``, without the realm, so that a host of
+	that name in any realm the server trusts would match, and a
+	principal with no instance, such as the Active Directory machine
+	account ``WEB1$@EXAMPLE.COM``, not at all; trusting hosts needs
+	gss-proxy.
+
+For example, to let the web servers ``WEB1`` and ``WEB2`` assert only
+``httpd_t``::
+
+	options auth_rpcgss gss3_label_policy=2 gss3_trusted_hosts=WEB?$@EXAMPLE.COM=*:*:httpd_t:*
+
+A label is turned into an LSM subject with the LSM's own context
+syntax; only label format specifier 0, which carries the context
+string unchanged, is supported.
+
+Setting the parameters
+----------------------
+
+Set the parameters when the module loads, in a file in
+``/etc/modprobe.d/``::
+
+	options auth_rpcgss gss3_label_policy=2 gss3_trusted_hosts=WEB?$@EXAMPLE.COM=*:*:httpd_t:*;DB1$@EXAMPLE.COM
+
+Separate the entries with ``;`` there, or put the whole value in double
+quotes if it has spaces; ``$`` is not special. ``modprobe -c | grep
+auth_rpcgss`` shows how the options were read. If ``auth_rpcgss`` is
+loaded from an initramfs, rebuild the initramfs after changing them.
+
+An invalid value at load time, such as a policy that does not exist,
+policy 1 without ``CONFIG_SUNRPC_GSS3_LABEL_TESTING``, or a list that
+is too long, makes ``auth_rpcgss`` fail to load. nfsd depends on it and
+does not start either, and no Kerberos NFS works on the host until the
+options are fixed. The kernel log says which parameter was refused.
+
+While the module is loaded, root can change both parameters in
+``/sys/module/auth_rpcgss/parameters/`` (quote the value in the shell,
+since principals contain ``$``)::
+
+	echo 'WEB?$@EXAMPLE.COM=*:*:httpd_t:*;DB1$@EXAMPLE.COM' > /sys/module/auth_rpcgss/parameters/gss3_trusted_hosts
+
+A value that is refused leaves the old one in place. Changes made this
+way are lost when the module is reloaded or the host reboots. They
+apply to RPCSEC_GSS_CREATE calls made afterwards: a child handle already
+created keeps its label until its client destroys it or its context
+expires. To drop the existing contexts at once, flush the context
+cache; clients then set up new contexts, and new children are checked
+against the new settings::
+
+	echo $(date +%s) > /proc/net/rpc/auth.rpcsec.context/flush
+
+``gss3_label_policy`` takes a single value. ``gss3_trusted_hosts`` holds
+at most 1023 characters; a longer value is refused with ``ENOSPC`` and
+the log message ``gss3_trusted_hosts: string doesn't fit in 1023
+chars.`` Within that, there is no limit on the number of entries.
+Each entry has one principal pattern and at most one label pattern: to
+let a host assert several labels, list it once per label, or use one
+pattern that matches them all. A label is believed if any entry matches
+both the host and the label. glob(7) patterns let one entry cover many
+hosts, such as ``WEB?$@EXAMPLE.COM`` or ``*$@EXAMPLE.COM``.
+
+
+Requests without a label
+========================
+
+A request whose client asserts no label, such as one with ``sec=sys``
+or from a client without RPCSEC_GSSv3, is performed as nfsd's own
+subject. For SELinux that is ``kernel_t``, which is unconfined, so MAC
+then only applies to clients that choose it. The ``nfsd`` module
+parameter ``default_label`` enforces labels on all exports: such
+requests act as the subject it names instead::
+
+	options nfsd default_label=system_u:system_r:nfsd_unlabeled_t:s0
+
+It applies to every export, every security flavor and every NFS
+version, and to local clients using LOCALIO, where the local process's
+own subject also needs the LSM's permission to act as it; without it,
+the client's I/O goes to nfsd over the network protocol instead. If the
+LSM does not recognize the subject, or it is nfsd's own, nfsd does not
+load. SELinux recognizes no label until its policy is loaded, so nfsd
+has to be a module that loads after that, not built into the kernel.
+When it loads, it logs::
+
+	nfsd: labels enforced on all exports: requests without an RPCSEC_GSSv3 label assertion act as system_u:system_r:nfsd_unlabeled_t:s0
+
+
+LSM policy
+==========
+
+nfsd must be allowed to act as each subject. For SELinux, nfsd runs as
+``kernel_t`` and needs the ``kernel_service use_as_override``
+permission on each domain clients may assert, and on the
+``default_label`` domain::
+
+	allow kernel_t httpd_t:kernel_service use_as_override;
+
+The policy for the asserted domains then governs what their requests
+may do: opening, reading and writing files, creating files and the
+labels they get, relabelling with ``sec_label``, and taking byte-range
+locks (the ``file lock`` permission).
+
+Denials are logged as usual, with ``comm="nfsd"`` and the asserted
+domain as the source context.
+
+The LSM has to check what nfsd, a kernel thread, does as another
+subject. Of the LSMs in the kernel only SELinux does: Smack does not
+restrict kernel threads, and AppArmor cannot make them act as another
+subject. Without SELinux, nfsd does not load with a ``default_label``,
+and it refuses every request that asserts a label, rather than perform
+it with nothing enforced, and logs once::
+
+	nfsd: labels are only enforced with SELinux: refusing requests that assert one
+
+A client asserting nfsd's own subject is refused too, and that is logged
+once as well.
+
+
+Limitations
+===========
+
+- A client holding a delegation opens the file for its processes
+  without an OPEN. The server only answers the ACCESS calls the client
+  makes with each process's label, which check reading, writing and
+  executing, but not SELinux's separate ``open`` permission. With a
+  directory delegation the server sends the client the names,
+  filehandles and attributes of entries added to the directory without
+  checking ``getattr`` as any subject, and the client answers ``stat()``
+  from them. Data the client caches is not checked by the server at
+  all. The client host is trusted to enforce its processes' labels for
+  what it caches. ``sysctl fs.leases-enable=0`` stops nfsd granting
+  delegations.
+
+- The client caches the server's ACCESS answers for as long as it holds
+  a delegation. So that a change of policy reaches new opens, nfsd
+  recalls every delegation when the LSM reports a policy change, once a
+  request has acted as an asserted subject or as ``default_label``'s.
+  SELinux reports one when policy is loaded, a boolean changes or
+  enforcing mode is switched.
+
+- With a pNFS layout, clients read and write the storage or the data
+  servers directly, and this server's LSM sees none of it. A change of
+  policy does not recall layouts. Do not export with the ``pnfs`` option
+  where labels must be enforced.
+
+- While processes with different labels have the same file open over
+  NFSv4, the server opens and closes the file for each read or write of
+  all but the first of them.
+
+- ``gss3_trusted_hosts`` is a single module parameter of at most 1023
+  characters (see "Setting the parameters" above). Glob patterns keep
+  the list short; a site whose trusted hosts and labels do not fit in
+  it cannot list them all.
-- 
2.56.0

