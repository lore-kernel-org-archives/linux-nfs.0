Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798660925;
	b=QuxNYyDeLPgLsWd098LssHkPNB7kBhk1Ziwg9BAS7Yd7hiQjBfk2bKK1C2DDY5h9g6YP
	 v/e1/zUXQPkyFKpwTL4ebVx94bMvTHM7er/zuBC5MxNySoEEZvhJV4dcxjdQhTmIMpsOK
	 6JGW1aXE9tXm0VkMcaGWhilJfIAiwt9jo5nlwmIbKwQ+8wsIV9ymTKGZNiFHI5zV16LIr
	 SXuARMVjnywM0RbmKe8RRrvqYGxvgZPr6OqigfXJBnnD/Fhdcuy7O5qI1W20gCMo0cKAp
	 Gj0jM0TSnqnnBqVK0cEvvOvq3EO/Z5EKUnw1zPmS/Ua5g3GWijYWPFVcL9SUZ/ORXhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
	b=QvTL5vyxIE4QQtToEMdshVQe/fw/v1KyQjAzLpbBBhID2c1ywEIfubkheJ01wkSrCywg
	 bspTdDmpUFKKPSttDW28zgkXin6QFkppi3SjiX2yce9W04FbXY4nBri/FOuwy0DdNaXHy
	 0qjf8TtFOMTvVr9XQyiKGr/cGcVGGh/lK/V+NQ/1Ev+SscYwcqf1XbFBZe+xuL+M1NX3K
	 WOsWAawyM4qG96p7Q3ykzLzu8Ku0SjbCkn/a9a7weud1o4jqsV+QtbzupX/Pw3I/FRfe6
	 inKYv6K/EFBMIgxUfpdF21hIb/to1jbCDA74jDGB0eVg/YAof2tmXAo1DASSC7qCsOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL235BvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC83606A685
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 20:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC83606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL235BvF
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680ce67bfaaso5305118d50.3
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 12:02:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798660924; cv=none;
        d=google.com; s=arc-20260327;
        b=gSlxYIF1lbzO6GyP+pEW56GccHxzePsQAdUrS9KAYz4btJNW3czklBSvRG4GsD4BNd
         CR5ER5euduJYP3JcU6y+uH7LTMIBuuVe+2bnGQtDIcfR1tiGqYh6flGXu6/UrUtzXCCh
         YdoPypbRBDmgUl2FMixZN6MqbZoXNRGk9S0DnCSq/Pa6MUK4Rfx7Xrg19yHy42xcfyRG
         vLCaFbI3eIZtByV1akx8nSfjSLRMxK/EXc0ISh0ObXNlalH6Ym0I+Xk8zlvHapKQ9DWg
         AoNpBRfG9YaFwEs5AeqRHyqefi72TkdpLQC0v1znot26/FBqv3DgFsiCMHCLiFZNmPSv
         cnrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        fh=IABDxDoUmSg94AeZj7208J4gEmOmXP376NuGpwplj14=;
        b=fs7FpA52BOlMlTww87Z4P2whMtUjwb5xQto+/CHoou3PTeLePv56jLOriQFZbg9etx
         A0WK5PS9W+E/2Lce738qeOrKcATaNn1lHi7XPqbvoxwSrJD7kRQSk9XmJoB1SnKnZgQ7
         RERUpjuPSsdICqT/bVuP/3ZTb+N4f/REnhy6o+F35VuRPrEvZ5kMw3OrJl4Bz+U4n4jb
         /URf5bM69YZ/gjfdy6nzu6FoZH9o5AQBUeRWHbh0VIQAmPUD+uJ3Lz4OrVTcJcaiKpT0
         flDKl4sNNoL7JavQ0/TlO1yXy25zlU8cwYbmkx9odVK677fXS/p8apCW6ALOMmhqBneU
         Q12Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660924; x=1799265724; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        b=iL235BvFdnQWDQBEleAq01vDCmsoQyqkx1CeKzbhm3RI7DKB6muTxBEDQTLgof+UuR
         EBNIC2raPn5D7Qmd4bo3i6dE2XFIU9Y6FBrkMUNKn8NOnDJo1DjM7b6xSdPAvmYJQS15
         2PRKEZAmAA/4m4Mr0aekuanfTLD/NNfzdqr+gMs2UnFazDZ5r4qih2sa+/YDdCvs84lg
         G/6OzV3QrUg+PdRJkjxV5OeuKrXs9IUYriXgxesIAv90c6rzU425n97oaGs3Hd21Lq+E
         /iIhbcxD/Jy9DrmSPEvH5ehSBco97Ou+9DeO70X7OQVzh4inx2CAcdU1DwUSc6r3VUn4
         jpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660924; x=1799265724;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        b=wzpllqjMaJ9Gyx66E09C/IMP9iR1KXQaUee7cjAzTvKsvy/+NjdeE6LPhbYcAIoMbE
         cZgmpH0hJRoaeJRPHvqLQY2faiLBehaelwyxKwfoAMpN42fPvpczgDtUzC/fn6TCTPLj
         Lg3IwHFVToYcI0d5u5yKu7F4+Anog39z4ui+HSHSk5AZ+kDUuERJGe5LrV2oSJncNpxW
         v4X9gc45y0IAyRdeGtMyjAQmVilorKY0S1KE2tAL+t6baV4EFP8cDftKIWgegUKCddWS
         ywCa0DMGEIAtwa+P8GoFbW7mQUKxyziDLPNBkSYxa58+1h46OLRcFoMdn2NXrwuxz/DS
         UMUw==
X-Gm-Message-State: AB4q+uHb9YVBnaGDGJJTMVJdFyVtcCKntDbKVKOYSX++uXKdpmWob3wQ
	U1LiLIT+rTOQW6zACKimHplZFTt9QD9UZvIgZq1kXmGeHRMALmCvTrjNe7b2UlyTwZwUaK6Xex8
	6CSkwUg88XWGBDBxxISdKRmoCYwNZWxHTTw==
X-Gm-Gg: AZFdTZd8o6m2zczC0K7DLtiHJON1quhXXCvpkz4wtCAIlrXWuW+x+GgGYrGqAt3A3yF
	SmUmj09DPFPF29aR4a8c5Sps6UKY3k9CbkzLM9wCZmPgpxgPV004ZCEQOQMi1w+Cam8I5DANIHx
	uJz/Hm9jwqxYsqRyUxknX09D/iFMiSseyZOsr3aFTY7ILgsqcbvVNicj3aRzAkp0q5mHhUXlwR2
	qaFgmJ3jKLrLd+DgmCIXwbdE5vYEZUvpMhdw3wGJy9+fA6YGhE++08cfb1LSzj4yDI9OdrBb3rG
	fIEIL6F4jM535KvT7t2fJLSjSIz1MLUehfmCL15aZY+JhQxFnA34srcS50Cq+KfiB/0NfOFwW9/
	aSJKZIc67NoQYAaujIZFGjHgIZ1ju9cL8QvRDDGZQjI+IFaCO1tWSXBopfZH/W+CCA8IEP53n7T
	f7DwEjali/rHoxRlTR+gDPexiR4qnzj5XvE9OJmepgwA==
X-Received: by 2002:a05:690e:4812:b0:680:57a8:2f04 with SMTP id
 956f58d0204a3-6820e9c59bbmr5957561d50.1.1798660923799; Wed, 30 Dec 2026
 12:02:03 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com> <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
In-Reply-To: <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
From: ronnie sahlberg <ronniesahlberg@gmail.com>
Date: Thu, 31 Dec 2026 06:01:51 +1000
X-Gm-Features: Aa3M54qGW9fZnparoG7ry9Y61QZIo0xNLidK82ektsmCKi8r39InhiomvMMjWuc
Message-ID: <CAN05THS5SV0PKfqgEq4VTnmzp_QfiP9r_PuK_XCJT_va=qGkiQ@mail.gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	selinux@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 31 Dec 2026 at 00:14, Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Tue, Dec 29, 2026, at 11:32 AM, Ronnie Sahlberg wrote:
> > With Labeled NFS (RFC 7862), a client can store and fetch the security
> > labels of files, but the server does not know the label of the process
> > making a request. Only the clients enforce the MAC policy.
> >
> > This series adds the "Full Mode" of RFC 7204: the client asserts the
> > label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> > as that subject, so that the server's own policy is enforced as well.
> >
> >  - 1-8 are the server side: label assertions, acting as the asserted
> >    subject, and multi-principal authentication, with which a label is
> >    only believed if a trusted host vouches for it.
> >  - 9-12 are the client side, with a new mount option, gss3label=.
> >  - 13-14 are documentation.
> >
> > No labels are used by default: the server refuses labels unless
> > gss3_label_policy is set, and the client asserts none without the mount
> > option. The server only accepts labels with SELinux.
> >
> > The client and the server can be merged separately. They are posted
> > together because neither can be tested in-tree without the other.
> >
> > The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> > posted separately.
>
> Hi Ronnie!
>
> The server work is intriguing. It can proceed with review and merge
> once the NFS client maintainers commit to their side, because as you
> noted, this work becomes meaningful only when there is at least one
> client and one server implementation.
>
> A set of new pynfs tests would be useful too and might count at least
> partially as a client implementation, for the purpose of having the
> ability to test the server.

Will add that to pynfs.

I should also mention that libnfs has support for labels and
multi-principal authentication.
I have used libnfs in manual testing against knfsd in this series.
With pynfs client support that will make two implementations to test knfsd with.

Finally, I added support a while ago for this to wireshark.  To not
spam the list
I can share network captures and keytabs for decryption in wireshark
with interested
parties off-list.

ronnie

>
>
> > Known limits:
> >  - NFSv3 works, but has no file labels.
> >  - pNFS and LOCALIO are not used on mounts with gss3label.
> >  - Not tested: NFSv4 migration, and refusing labels with Smack.
> >
> > Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> > kernels and earlier versions with KASAN, lockdep and kmemleak.
> >
> > AI was used to prepare this series, test and review. Claude Opus 5.6.
> >
> > A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> > them for server-to-server copy.
>
>
> --
> Chuck Lever
