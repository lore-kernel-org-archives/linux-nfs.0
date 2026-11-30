Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=ldsJMvKLVT8sfRFCcbPw6sem/chpqosQonMIDTY2lnWVsFIUtQYh460HcHGXBsfza/yR
	 2cbiUN/jGK1FPMg6xbwn9OZqG6FjXZSZoLAUpx6bfb0q6AWJJJGM3YhTSOq2PCv+yoa63
	 uZbxKcLY87ZuA2noXlD9xn6Hkjxh+3FUIwUsLtLx5pHjuBeBUTMcC+3JutsLpxVGMfZPO
	 zEKuBR7EekwcUFqp3CHbiGic1V8SgUNLNLWQRZJMgJD+4aslXg50GpBrIcMOfV/zl+Vpx
	 LV4yntRqVXVAxKBhBWlnKD9kSLdq7cLU+/S5q061HMf+lFiAQiZ2O1HuIODj1JD6w9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=gaoZuwQKhv6S8b0JOYS/jw0piLwQdo1267q9yHhYQwmzkFqeuf2eg/cDNLQ9B90i+e18
	 VTShdX+Uk4Ad60yOijb+7GiMMs2jNe2CL6LdP8PFCTpwWP51rL1w8WghRc+h10BQtrMga
	 tCY9lgUO6eCFkbn6rMWuMx2eDbZWb/fTh9dMvhac8AULPtMlPytOXpR0keTg+nk0hQIpP
	 MrMLgAPr4tNo84CiitsTPU9clDj2OnCSUepjMCa8WlzaCZZ8r6FcxDAUJ1Ch8HJ6T4/w1
	 U6NdzosyWCcTyb43r8LSGD70rMxmXGYUkXZifOu2ImOKgKXidL1cOPKtAG0oFII26iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CFE606A333
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ace304021eso107060671fa.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=1Kb5cXLkQc7g/2vz22rM9HXgBKc4/wtRH3/jjIwsOFZCyBngSswH0jpTkB5uv1+3Mo
         4xct161WHlYIdBODJDIyqHBFpMFs9LI3QWoLnO5fvN8cfznac1eEIUgaex1aler4w7dJ
         AMC9vsPGyStE5kMDvujNpsmRiYGpS5raNbc9fXZQJX/k8zaTU3Pp/k1rD+SBkthJ6GT3
         aoBAfm1K7YQcGaIej79PeQwoTybiqJ2x5S2KS6An29DZBFA88CftJvsVdU4YVfkqbcSq
         XYO53V32HJwZtoOMO0qJruVMNavRH61DQHqPUqc56lxQGKyUCjAOVv/384WiylemtR1k
         emYg==
X-Forwarded-Encrypted: i=1; AL+hErFhfgMsUwsW74N20ZxPCk/JpsqjaAiD5h1Ipc/WKD4XvX3k66SAEhgm5frcvINOT7287+ku/5wXq4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IRxCkJdEfjwjDxtoQ492GfYJ1z7P5Ddco5ZOOV1GNMf2Z6rfu
	npvUa2HrOqAUIXdcYniq9sI1s7OvaQCoWXSGpetnroLKeWVCXUU0H2IbAdGQbLV64BdT5Q==
X-Gm-Gg: AZFdTZeUaZYEXUCr0ObrMOfVIGrnXJ28LokZiez6xPnGWiZT887S9NWg0iETgwgI6Gb
	3eq2VRh35m+xDnA4LlfWXt6AaCfL3VYgw0Y4g/CIgKEQyXJZWJMMpLz3RgjS7WeDGm2garzX6jm
	UsAoxwRkpCWK0nlM04hSUoqwD01x92tMXREANqET/F51MCEacCwzGOo6yiKS9B1dLXmcRncA9k9
	dBBwt85yGguCEH6yM5c7GDKCSnDujlE6rHwlM80+562Pf0qzE980/CdZKJFvyKIX975I5qaIsCm
	pvH1UOp3TWntNM6r4FcgZKMy3LtQSR1seBSie2tXYWeumMI38MRMC5WNTl7VsxnEfmjSI4dQLTS
	39KdumERX3pv86x/YnNjHM/VAonkNQ6R7568Ubs5a2oy9ertVObkFJyzDvZSzMY3pHnF4ravFEG
	TYUF8CFxk/fUrpgyma1jTm+BGtBX8MRGbZwcur39x0TtFGME5RBewFQRM4CxwoilPaI0VSEG7py
	Vo7ZV6dY+ShNWeVXbPggqwvwdgD3K8nfmqpWNMxpx4+cIERBIxtixXpAWciL1IPmO5cR89v2eq+
	ds44CEzUJdk2qM4S8Myy9InmdjERSPlQszxQ8lcUfX14bkWzi1bIzuuWzNhR4VYfC1TxR3fGU1c
	dMZqjPz8Kju+9/2eX3qBLv3/rgqkMHVMtswcMLkhjlPstU0czgNweyXLfoOc=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
