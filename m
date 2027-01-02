Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798879342;
	b=ZjdIn0LcWGoC1DrOh7LN0K4gM4ih5zUfJ9qUsI89RaHScJDYhSVZRJziX2dGuhWYQ8gk
	 bzBmvtYro0xq1Vf4nCpZihzJiRmagtHV3pvz7yJBRvYPJCSUHHsw6jv9apqpoT1ScfWSr
	 bNmr+RTWh4gOHXUpNRjyu0n0GOKPvzp/y68VXUzjiCeE6uR45h9gVyn1yjwnNQEXVhh+W
	 A4LPORoqF/fwh7uqqPbSgf6StbcanFjw1/bVogok8GjxIjp5N7ZUzgWMn3lQIjGCY1xz+
	 +L9MHLdIbsHT2ScJaw6Z/OOTENMEUny/vI1gqb8/dimQcQ+G0CDh3BG0BoSCw9BGdSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
	b=daGVokmH523M6TLY8L8TTSIa1tQ0qbNQuj68a8n89DlvLwcf4yjCKid6NO46qtsR5Q7B
	 rEwXiR4nndzX58WEjs4QZytMHh1VzAyfSYcs6UNyexVdmaKWF2P6hNHr0dedCdgvSsX2h
	 EyjpOwvx/YDFwXbqnzAU0yMDpPhhnsaCW0b/wafrlEGOt693CsMxkaJvZl5yHxx7qtsI2
	 YaP38tikxJulyi3r7Mkb6L3QM8PhJ8aFZlpIcE575q9u9sTyvBFIEKQRuM6SDNvqsSmlo
	 q7YHtTrHSG4W6b/CJ1MGmefSTskJXDYteorJrPtTf45skpAoz9n5/ebkhnGYZ6YOvNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdi5I4G1;
	arc=fail smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A4A606A31F
	for <linux-nfs@vger.kernel.org>; Sat,  2 Jan 2027 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdi5I4G1
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5588e01920so1408589666b.0
        for <linux-nfs@vger.kernel.org>; Sat, 02 Jan 2027 00:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798879341; cv=none;
        d=google.com; s=arc-20260327;
        b=XQjWuOeoQo4rwkDnf7Togf4tph4Q0cozBiG9pWLcQiUekCWu6t0qBfDc7AxqToNOJ7
         /jTUOGZcsD+AEuEgx6BTusdEyadFXB+1G6nd4p8lH7SDZ38FA3xksTtT04QuHz03va9/
         pxP8tSTobNhYnXvMbZVOs16hQ92QRolwpYASkhPhfODsg4LveQy8e7yVsbim0CN3/W+T
         KRRtlWGtRtYB+ATWledAAHT3s43GXiXHJMTPvk/hJxsBH4ZZ6GW449yLllDsanLbp5WB
         2jrDFdV8ODMJEg466GK4u9WOcJrtkiaC7yUZ0NF/pgnq57XjSCiPArgehTC5rE+xP+gA
         yI1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        fh=mozjwWQluCduDtB9V5WH5xc1MtASmqNtsPEqqEAzqkE=;
        b=Lq4VCR2BrrwC8s5Uu8mo/8yT3DkxFgg0bhyUXpQFANy1iqmsrJM1xRzODi+kNqRj38
         xmg8ZRRhkrIJFsrvxJDxD44bVRjlp9Y8vwv8/aNBKsT/zM8nz+aFcb4SevLbPuXLjwgV
         gtWFkU9ycHgU8KNwzUvHnb8kGIMx8c/bHSRIQWwmKCh69OE7ZuIOeoC9RPVwszdbhxe5
         jtUs2eqi0iODB4BMLf599YOlVrTf9R+v/iA1RG8BX0KEUe0tOPJI0o62vA0dFKStfrxJ
         Emt1v04aF3LnSFPXgxKD7LcDHvyIzFzURuAC/iq3nKn0CdBiUE9C2NjrKNwIVf3LXZMl
         xZtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798879341; x=1799484141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        b=mdi5I4G1coPxRxk5BIeXYp0xYTSYcASFvEibEprQemi9/dJNvaPWe0e77fImgmVy5n
         FnWg805jTztqE8ecI8WWvdlTGlp7/tlsaVCTAlgteB1z1ZpiK5bes6hN6ePfqlV2bGLV
         7nRFzZYt1YKEnbfRAwmSB9MU8lLoOIbzVqQ4Y659SfiNp8l5Pfp0/i3C773kXJc0lyl6
         NOIGUzg1bjh6Ka2Q4GKudvijymPF1uCQ9XMD0H827K4IWRKGv1Lbf0JCZ8/I/aZSd4c9
         Ulf/IPdIrS9ndlxHRggFSCrNy8OWqvpHdA+gXf69cMRG9il412Uv3DVEyuRRabHBZEva
         39uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879341; x=1799484141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        b=IDG+EYStEIxJ4wDiwBnPjJmFPLoYDtrPtkGnl7oX44uA/kjGPrRZrNSBhNxR61sYtA
         yDF+LKOjNYCDYXcWzrEIa0+A8pDBkjkNV2uvcZqUOx84hukunmtO63aQU7dEjtOFqvfO
         kh9H44nq6B9YF4wG9sWgDUxZQiBeIUkUywopfJXrP0fL5H60v/nb69WusIr53+1vzYJi
         kVYwLB10AV0jDp3XNi8fjB5xIkE6W40TBAa4U1/ILD1dZ0QESuVPRCRlsEhKraaIv4g/
         43A3JQ0W++zrSct0PKKR0vXkpXuly7+MWvXvdMH4UutUH7advOmZ7IbdXYNmjfBk8QAm
         CxSg==
X-Gm-Message-State: AB4q+uFbYjuO0xJyQTiPML6Qr/TZqOZyXg7olhx/aB/UctxFZgn9rMR1
	nuss/Z221jNI7gAnNyAckgIgyjUr1/iQpn8rc/3WvAABpwh9DyY328CsHTo2gzUy61NUxuUSO12
	cMkHceUI5AWo2nGWU2L4nqV7JJzXJN60=
X-Gm-Gg: AZFdTZf/TU3AkVFfRZzlzHe7Dq63yWaRujQY0kXKni1A1CKuyGDl6YYycQxScYEVa6D
	AhKuqguoW4JpOgxCwOEASCXD38SFQfSBmD2VSTLgsxYwguAY5UcHVK3mmZ6Erb+Ow3dFB9VCujc
	Lnk90SaocT0Yu/PNyTOu25dNi68LpLQKHQoRceS0JGOiY7bgG1bkWa1PMqLmosYd89i1fwQ5k5g
	NZ4aAIMzVU0m3ICsrh1wwhYKezXFGJFqm7lN02WzvcX5daV1IYn8ZvF68aoI2fr+0CnJeUzi/R6
	MqPu6gnZzW/tJID56ljKy3qh+ihaYuX7DNFLiQ6MjLXXf12tQDkn1Ou/qrImtrZbVhOzse/57o+
	IubPkgZZdtjrsTfAHTgniHKKOmz57cZHHEMSMFg5D4gnFkR7ih8/SL4xVgUA=
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr2203163466b.28.1798879340728; Sat, 02 Jan 2027
 00:42:20 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
From: Lionel Cons <lionelcons1972@gmail.com>
Date: Sat, 2 Jan 2027 09:41:00 +0100
X-Gm-Features: Aa3M54pxCxax7uv3pMe22rjuSjef6dAz63WBTmjb-OVQ6ZDHkUZyFoB0wkIXOPk
Message-ID: <CAPJSo4VyAqNRisoP1xe-_Nz--NnuFvSkN1itenSH+tWY8o_7wQ@mail.gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
To: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Paul Moore <paul@paul-moore.com>, selinux@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 17:35, Ronnie Sahlberg <ronniesahlberg@gmail.com> wrote:
>
> With Labeled NFS (RFC 7862), a client can store and fetch the security
> labels of files, but the server does not know the label of the process
> making a request. Only the clients enforce the MAC policy.
>
> This series adds the "Full Mode" of RFC 7204: the client asserts the
> label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> as that subject, so that the server's own policy is enforced as well.
>
>  - 1-8 are the server side: label assertions, acting as the asserted
>    subject, and multi-principal authentication, with which a label is
>    only believed if a trusted host vouches for it.
>  - 9-12 are the client side, with a new mount option, gss3label=.
>  - 13-14 are documentation.
>
> No labels are used by default: the server refuses labels unless
> gss3_label_policy is set, and the client asserts none without the mount
> option. The server only accepts labels with SELinux.
>
> The client and the server can be merged separately. They are posted
> together because neither can be tested in-tree without the other.
>
> The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> posted separately.
>
> Known limits:
>  - NFSv3 works, but has no file labels.
>  - pNFS and LOCALIO are not used on mounts with gss3label.
>  - Not tested: NFSv4 migration, and refusing labels with Smack.
>
> Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> kernels and earlier versions with KASAN, lockdep and kmemleak.
>
> AI was used to prepare this series, test and review. Claude Opus 5.6.
>
> A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> them for server-to-server copy.

Will this work also include FATTR4_SACL support?

Lionel
