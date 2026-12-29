Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798541258;
	b=wdK8qfLPowARbChVKCasOQ1b+/jLqK2NFqteJNofoMUFEZjZmcVmSMJZL4UFjTZY3HpN
	 eppUPjsfyRwAciIr9hdG+mRDFqIPCATae9N+nMXLC5qHJhkPH72jlcN73f0fzllHyzzXh
	 joeX1zN8UFaAibHGvpMwq28FAEAMHxnSGj+++evRtvmG4msJ/tGLD19FVLgLwUxKyBP1M
	 uktCQ2crKgI7bphfywg43kfceLYTf2D0+xGzP0q+WeT5t3ldedGlxZjPHN5n1VgDElcXy
	 Ir+2Inwd7DaAF3S7QIE7Shc2iFeGRWJH63cfkMCj6mVI5hsx9QVTQu9z/+U+t3x/SuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EMSS0/HvoGi2zm1drLM64T1ESZq9RP59CwR1EZmGlfw=;
	b=aQ4wqzzO9huc+VFc/+eBe+36ifHN0L01bn+lXO8ll5Mv2zoCm2b5L5rfwQgUB8YtVYyQ
	 201N61aNqKvG8Ynuqp035jOcnVrT6UF6rdQQtGGWObRZ6C1npoa+5N0lPORkEoRsDQWFn
	 f/wVMOpcPIGxU8WPc26V+1Ld2WnQ1HPz84XBp/9hw8orJH+C6vcSvgDTs2AToyzAmDE8I
	 0vFl2BoSyKE3eNuLEXT+5+FUnVGzXHiSQrA79jA2ZZ+FUb2TlW42PRpbXRrXhAJWGVUg6
	 P0ZEguCkdRXSL7ZErFvVc1bw4EaFSIqGgD9d4GmTBORvhzwnTnlPjXVK7pGkT89TbXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igNqSQJG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9158606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 10:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9158606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igNqSQJG
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-730d908d5bdso3311393eaf.0
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 02:47:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798541257; cv=none;
        d=google.com; s=arc-20260327;
        b=BYu+VSbkFVh5yzqUktaSCEUqkWjdObl3QiQa4SuE6ucsciZhcbcrxYTJKkyDqo4HO2
         mHEX9ydfxa4pd0Qr6TMn9XrqJH+ulQbqqKzTIL0ldt+W7GbMxJmdLz9piQGGoq/v/mlD
         JMS7zdRvxw49mlchs7IlsksKjkUBDWeZNQKOyXovGy9vkZWUr9wfkwNuZqjJJI0cMNvd
         wS0f2jt9UBgQrQ/DEev4e3qAWeLS6SNYb091DprLC9BSxD0T7GojFjxPO+2aITwTttxQ
         1qtSJTuCtuIVZb4OLXs0X2xUGi5kZgG3aKIw+nQbqGW4HLc9JFGGLbGgNY1cTc4bT67E
         +N6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EMSS0/HvoGi2zm1drLM64T1ESZq9RP59CwR1EZmGlfw=;
        fh=QZBDkM2MTKxg27SDjz/jRS30qFJHth+1+pgRZP4iJfk=;
        b=mUq54mDllW/rnlhi1VxoYkxerQ1ScU+sfJLQyATNleCSRefGrXBmGs+tE7i69/zFi9
         Hs536WF4o+yfDCZSPXR+fims5sGsuuaA7Ddqkhv+vAjoCMbYYa+fsiXEJmlK/fZXopKM
         jLf4wtVuHlXvQDo4Lju8HlvR9cDAcPLq2VEiETXv0qmjnQg6iWTjvLCqI3lSELpwoqWv
         uoxl5NjtiJQ6J+fbxn+FGXLE0cGYeUmm6+yAlYK+j1EpcxfzwcbiAIagFhpc+1YeRR3X
         OhEfKg7LA/dM2sTX7JtL9671BEWVYW8x/b5AmfWQ63RZPpiz6sqBmaCRK1IJx9UMfTc0
         fe4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798541257; x=1799146057; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMSS0/HvoGi2zm1drLM64T1ESZq9RP59CwR1EZmGlfw=;
        b=igNqSQJG5RqAaoH0QoVfQtmTcrgNsRUUYsrjHbKu6B+COWx/hpra/EgyyUJ+D/dq5A
         LZYyucUZTvqnFN46KgBavhWT8ZRW/8/E+OW9/thOOTFl98/kMB/tpX4r0SXalv5M1SZF
         ZtzvibtaOjle10ZhSGOUcqWeq59KmL+QC/pvaQGFw0OrR4xrTBXNYWGJgLPnX1bMz8bC
         aTOXFebjk+PwbM8Q4tqu0Nk1V2GOmv3j309T0TzQiTRsy8+B3/vzFC6lKzYOAtOV1QTK
         cRnpA8vaegfkw6pQBLSituedv4Ttn61ACUh0xz+u6IUTImw5VP2T3kVdQ412WAhFCNoZ
         61lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541257; x=1799146057;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EMSS0/HvoGi2zm1drLM64T1ESZq9RP59CwR1EZmGlfw=;
        b=GI4tYbuTwG1NAporyX1F5L3ZDYbQfjonFU3VbJxa0ESWQlyR9PCrwnwqi6OnYZmvNa
         mPoHyQE4Dj/O7V0imQJqrU1uuxWf/sry6dswPHaTJdBV6w64Szy5pDe2AV+V+Bj3DyA1
         9gJ4kMOZ+LH+XnoUfPAcGgbr8Lc0PwKUh7VJ++jB6mlv7ByH/f0HK3q/vzSf1LOj9/Ri
         eH37raJGvfM/NoF8mr15rpFDDCSFUqN+KzRR1cKslVkUKv7CsYdG/JKPC4gv17rJgfra
         tc6b/FjuiEqfPHmCtcapAcyJCuPSYkfZcNc6zuVtmpQ7shhJC6kYo9SAynCQaXRj8dR9
         ISJg==
X-Forwarded-Encrypted: i=1; AL+hErFtZBpbfzrCI3yBeYJGsb0zqFt2xrTqGBPb/X+l0+ThSUP4iukIiHdLySNOXOxBvnIllD28VJo0Rys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdYQa/No/+5DOlfZda3NwJEK00vy7iDuDvoOFTAyr6n9F8ZxPp
	rJRjghK4QImD0SEOCo2/pTqBvwbU/BaZg17q8xIUXNQyDZcVNtEzgozWHZ+qBt3abySguHdCDxn
	CEPImQ5eNmYahF8MAH1icMbKvpBEIEQQ=
X-Gm-Gg: AZFdTZf6qxeM8L1b6dnFcge2ESoCpogSHZMRnNvwNGydg0V5G8XZ6osfxntHmKW28xB
	BdneYpJLkd8CuLhropRXRCEPeCdaWvRu1zlkx5LDvuoxGUvHY/K5bsCy+joaZEvL4Osd8y+v1V5
	zs+bJmz5v7iaVaaos27F4uRkQ1joCgSXn+edxJBWN3f6hzeDM39BTCd4Ot2JdQa/BixVziABhGG
	RfY8kLMe/yMwsxDPpIMJoPhiYhp2aZXvJppBxD693fub983A7IiyZnCuHlJBlUNV71KirODa5VJ
	LIU8p5FMd1/nhBhbgS8QyEpam9hhNG8zoYslLLxzid/22xHupr28whh2DWItJAE4yXlxHTxmRwQ
	gOR8hGNz5UC9gi3e2h+S8EkIn5eTmrlUvRum3KEHczcBkARoSN1GuofIBcpsl
X-Received: by 2002:a05:6820:8587:20b0:724:59ff:1d51 with SMTP id
 006d021491bc7-73ac5cdaa87mr12468966eaf.57.1798541256692; Tue, 29 Dec 2026
 02:47:36 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228143238.2810738-1-zlang@kernel.org>
In-Reply-To: <20261228143238.2810738-1-zlang@kernel.org>
From: Cedric Blancher <cedric.blancher@gmail.com>
Date: Tue, 29 Dec 2026 11:46:00 +0100
X-Gm-Features: Aa3M54qTbSO22wqPpJ3soCy20AJzFjBppuu2IPtVlRRSfXywFBeq4J-T0cNLqDY
Message-ID: <CALXu0UfH+OxT4JtxGMJLNNRMGeVNcb_svcosmpRUdz8dY8MkSg@mail.gmail.com>
Subject: Linux NFSv4.1 client, only one backchannel? Re: [pynfs RFC PATCH]
 server41tests: test CREATE_SESSION forechannel slot minimums
To: Zorro Lang <zlang@kernel.org>
Cc: calum.mackay@cdmnet.org, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 15:32, Zorro Lang <zlang@kernel.org> wrote:
>
> Add min_slots-gated tests for servers enforcing a minimum forechannel
> slot count, plus a backchannel case in the create_session all group.
>
> Per RFC 8881 Section 18.36.3 a server may change the forechannel
> ca_maxrequests value in either direction, so a server enforcing a
> minimum raises a request for zero or one slot to at least two instead
> of rejecting it:
>
>  * CSESS30 (zero slots): NFS4_OK with ca_maxrequests >= 2
>    (min_slots flag).
>  * CSESS31 (one slot): NFS4_OK with ca_maxrequests >= 2
>    (min_slots flag).
>  * CSESS32 (two slots): NFS4_OK with ca_maxrequests == 2, guarding
>    against a server that ignores ca_maxrequests entirely
>    (min_slots flag).
>  * CSESS33 (one backchannel slot): NFS4_OK with
>    CREATE_SESSION4_FLAG_CONN_BACK_CHAN set and a backchannel
>    ca_maxrequests == 1 (create_session all flag); Linux clients
>    request one backchannel slot by default, so a server must not
>    over-restrict the backchannel.

Why do Linux clients only request one backchannel? I thought the Linux
client supports more than one backchannel?

Ced
-- 
Cedric Blancher <cedric.blancher@gmail.com>
[https://plus.google.com/u/0/+CedricBlancher/]
Institute Pasteur
