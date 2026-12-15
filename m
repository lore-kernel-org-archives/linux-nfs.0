Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322375;
	b=Bz8aEUTAycpsjrjarovmWBOpooVIqsVS5sL0tDbHH9vX0huXB6ffyOPiSF/GOCSUaExo
	 DpPcl3jl9X5JwDnRjnEdInMwc30IurrQIm9ahp59JUlp8rhhB48t/jaUyA21k1WIPafPh
	 Qa9GqD8jYdLXQ58XSdUl34jExkYXgaRDEfQKjjUkRL30YsViRNBnuMaCZDNvlFv3iwFz0
	 Lt3Sy8ZYvwCFxuA7XUT+i6SOZsBP9OR1Pt7Rk4+4FO3e1Bl8z+5LWM2cOxpG9S66QHiuf
	 DfdJMv8ucyo1ZDnQmQ6NuCM1oPPhNBiFBEJCnyK7nEAi8usdRm2lRvLgJT7Ko1NICsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=wmmZNLSi31dYScQmtb9n+pRYhCvO7fVEdThXOvc7L8+9WJ1Ev/dAzBj+SMZS75tOba8l
	 KkJjFAUivsMSCD4rCRDQjfSUQRQ+nEKYz0tS/UXac8bsrniPGdNBD722y/jkf+ZxLat/A
	 YHsh1Pj78qI37MznbyTtS7TygKtyGOZ4c67s6kZAf+4ZEX5pme8rXQhNBA1gXhFLcBxPr
	 CFoEWaUmR/OPvJSi58HXe7xzdQYKEjHsfkffG9q3FJhzoTSCnv2O43aeL+FIPWKXN7CW6
	 AwMZ9Q3w0TlWh36RaWt1IlHReBUePgzZyceMdTVXRJfMGTMIE300DVDtOAIkUL/pArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B107B60A262E
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B107B60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389adbf7965so16864eec.1
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322374; x=1797927174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=G3Ie06miD8Bc9OdwsJ3OsoBbOTXw4wB5rbIDr223Xz6O6OVhDDttbXcidqMEq/6F3Y
         CGVDoEdgUaPqVkjwc7Y325wJPjofssWD1PS0Ri0ypKEgPcjcAnsXZjy6ZmonycylFxoy
         covjaVJe+WSZmJNQxAvaQFoKWYMzkMYv8NLzPhSrcqJrpeTb+ib5xd0Udo44OYPzQmIJ
         j4L3nohrctB38exEw3sVUp/dJNXWExI4RX9JlvTtFZ81ZDH8q41WQDn6Xq2f23sI7Mt9
         XBXeKExgqGN1kGuCUCJQgPlUVfy0JXppibUf+hiVgI2UkAu9V/UtsXP383+PCo70Ar35
         Sk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322374; x=1797927174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=XUpH7+shYoDHAqRqjldCeYFoYIrV3CVUdcs7l2ji+l4zc/+9HNvLG2Y6jUr+1xZjPa
         rMvvSD3xZKIZwppp/iFv26T3HP1J0ca5dwTxfC52xWf8H1TKxc0rBeNYhItPnmUSQtDe
         5PmFDR5iAZeyo1R9lOXOWCF4n9QUzGloVfYYVXEPM9fkwfI+9HO3zS1lqeozeEccNRkP
         C+AL04wZZQBmOO0AoWSQ58O0Va35LyT79xMkaL/b5DXisl5NJx3ZJ2TyNIf4chT8bG+P
         wHjKd9hyarWmtnuytWCS08incHm9tcm0J0mVY49c4ZsihXqX3Ou2o8BQZqPfmfDNbf4C
         WsOw==
X-Forwarded-Encrypted: i=1; AL+hErHiYft1DmENIPR8fmTov2P0XY4huuke3ui39PDSSk8xQuOmmJJgbCLRjUtTLNSfjOrs3kmydoAq2TY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYoS7KGUB5FIxSxvPDfK9X8AxibMRb67m5p6DnADeKzsR48HTm
	24oi+9KtB9Tjd1uRoXsgFu5H8KvXkf8MzRhulW/aFwSxmZNm2XcHzprL
X-Gm-Gg: AZFdTZcD6DEdVRs9gj3FH4qXE5tnU7k+fJvgv+CHmxBlo5RcmarHXKXW9Ffp8sw3tg4
	28ECm+DI8Chi7MYVlWZ0yvPjeHnxyPgcSCAg+KkWuikIgIoFYS7bm9+hMFgQWApiI+BOG1gGeLY
	bqF9FRuX47P6fp+OllDNeXc7JLlZPDNe9E15q2RH8E/g89eiN7uM+/jFPNxXle3BT5D241+QWN8
	+OiFKLWRssAJXgMenJlJ+vxSfdpiSaRNHiizlYP8zVPi6FnIaZ5uAc0kWMWv4ey7Pw9nXdAZME1
	oL7kr7wi7gBlmkH8SkR7HM2CXWByzVhGW1mNLsgU5vMf9XpbwpX1qWvFhqBTPRw/C8VPyiyzGoC
	PLDxvkqT4X6g8/lvVbhOz5gX2yzok61uTF6BkKUS90cQTIhDFKINOVZt8cRbK5vAbCg2JyBhA/5
	Zr7lMNZkJsS5Bufq2HERfPDRKfIup59NBx+C9fQLH4lJIvSTY2tHBP1R7w+FCPHQvYh7bGjFZ4o
	pbMGt7UujTGTSSqwkzAxk/wBbZbRU2m+tq+TjT30qq4dEXrU0LvHVEo3eYBRprniRnr/qH8w1s2
	A/yo8jGgS43Mj/xPIk+oChtlwoZIrNGNEnQ6XgGZo99CCGwM8zDwqKljjCFldjwZGv/U7XbKKua
	nTy+45urglNX4P9P1iFXHDJCq8Yil7WDup68pagHO00BZ509amyX7sS4bYac=
X-Received: by 2002:a05:7301:410c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38a44914403mr1273478eec.7.1797322373564;
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 7/9] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:29 +0000
Message-ID: <20261215081231.96219-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

