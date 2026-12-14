Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282134;
	b=B96QsKHsD89YPCfY35o0PH9qytq93cmzyqPjjGDxRG3S0f/KjTHwTex0T2r1KW4JJ9ux
	 3wgCe/V09gTFjblgsVQQuh0O/Nk96VyIdYOr69xDLHM+1f6H3NYpHrpqVUOy+9YncrkiK
	 jI2KgK/8qE1GS6dGPap+y00bhhmZslO0GkePPr80l7l9LRkYo32DgWBzvqywNZWCM7PsP
	 MbPK7o3NjE1Gw/QfTiVh22sQNh1sgNthDasdKuVtHeMp23uxm6d9jBcAXQI6+RxeCRbQm
	 GW2jPE07CTQ8eSyWvAJEoSDAE1xTEy3rUER+iDpGZRuqm84leytXOM0yKpjWEm5cUdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0hmwfXEA6AUnJauQdxXZwlf2fyINYmXOwMEeG9BpAA4=;
	b=Rt9rXcwAGqmEkMIxpSL9ftkD675bKt7ZiLoUqOXVaPGZKg0Jcp1DxCZ0w47e/AlH48fu
	 YESA9kLsA55e1z9xjBUK6aZCEFB6zRQM802V0w1FZz7Yzdo+USq/MklCoy8+KTeWaYldT
	 7qp8ExdwWFCpHkuzXGU5sEDSJch35OV5M1Nl10jRv1y20F8li7eVouNAhUpJWxFLdvoG7
	 g4xABLtrG8XHN77UdbyiMJquvf64KhZzV1yqt2ZaIUWFw6y6ERi3gF139c23UY5JshvnW
	 KCOYm7+AloKE8dUifUmH+buildpEbRWo6MEyU//IrZshWmSi8oAkb5EdkntiJop1Ytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Iw2YJoix;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE40606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Iw2YJoix
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b92bf1fcc6so236958a91.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282133; x=1797886933; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0hmwfXEA6AUnJauQdxXZwlf2fyINYmXOwMEeG9BpAA4=;
        b=Iw2YJoixMkYKVy9a0+cOgsP+fd+teZVK7V0INBLRXgcvVp0SVs3BPGUHTwUp7aX0HV
         APx5N9GYR/tvj9lPxVP15AaDjq9BgfUZf727EUR10P8LYtk4kePnzOO7cPw6OLIaRuGo
         2YiZusY6QQXiVrB7RcjVkuAKIvc1SuvrZDpOKTePZCFjK995LFmBNxpO8Zecr/SWu65G
         gqhUPHBWnDk4US85LrjFq/JsvpOR/RTKBk2BMGD8q9bc2hOmtowE77upopl42cA3dEFw
         +oVI+I8B+/yc+2uRn/3/i0okIOJuMqlIE9Zlt58w4jnc/ON3vUl7ImSXICkBN77HH2oy
         fT7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282133; x=1797886933;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hmwfXEA6AUnJauQdxXZwlf2fyINYmXOwMEeG9BpAA4=;
        b=D5Zyg5Xs4sjASqCWwCySp5l+eqlKaRsZgNxVKYmMosqm+SWdIPX47qkbIcdOXWVsrv
         /A+QwXJlnogeBTQdQG7u5lIOpwf1Vl4vPj2GoGtV/FjK3MEIt1Frt9bNX7P0tlRWjlky
         DvDL9s0dZ2xS9PKyZ47fM1VHUJWIq9WGeUuvNrBb4OBvpS2sb5OAFvNYs1HPNRZKqv4F
         mG5bJAubZ59cgTm1e+aomxZq01Un5iCw0dihMBA1r15+JDakaC0Ms84om0nTY6iqqFuo
         fp+iSN3R2Vw62uj6Lqkuq5/rTaeuoqi1vRkWVBnSdrWKLF6d7k1joxK16I7QGu4c4c33
         YNqQ==
X-Forwarded-Encrypted: i=1; AL+hErGFFahLGwFOGI/A9X9qlE8JSmY4nKLHgN8btDf4GKE/DgkPixIjO3Qhm2ksv7wnWMvhToMPP0WAELY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ndllxre4zvL2VjeKjcNT0IwnKJSDCV9etPd5EC8bcO1UCY52
	A9shW9YWRk0/Lv9/S8sMKH43e8Y8OUSVxn8WpBDABhChRqihZA63WsT70lVusIQ6s+wvyBTb5NJ
	okClN4KeEVXpThR7UNT0JeYWUhX2U809divKp
X-Gm-Gg: AZFdTZezoPtx5q0omoet3dVwlM4c5uuBfYscV2L61Y+2e1WSTQ1K4r6QQCaSR/JD1h/
	/MqjmY1ngqtKTUUWRb1TH4mCRtNUAFd/ou7uY5b6Ftspne6eDq4+qOygG6OCaG5IH+WEB6V1PJa
	5HiiMGvjURmKdLSCdL+GLVDvOghmxzedptSy9lYjb/IqjX/HKBTvXAXG5StirbvY4P4dmTzUYu2
	PC+aOsRlPB0NerMONeDOMNVldUBK4FFQHgT5wMrhhlolzE2y5pmZkU8hBXyfwJfE8nW/EdotK1W
	5URMDtmEQDZtcxwhG1I6/PNEOLTpvfjeIhpdLipFG6/N4V1m8ZyowbSq9QtqUbjAWn3BhsLYjVB
	aU0N6Jojt/BqKMANMgQ11KccNV8t5lEYf378SNrE=
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr5989036a91.60.1797282133304;
        Mon, 14 Dec 2026 13:02:13 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5b61acsm409234a91.1.2026.12.14.13.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:13 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 35BB03417A7;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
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
Subject: Re: [PATCH v2 17/23] NFS: count an inode's requests by close
 generation
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-17-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-17-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209132.3021263.14181561222570164278.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=675;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=y1wOa6GrhFxKzRodUbjG2tGh8VHovisJutRkFCDw6TA=;
 b=xMDJ8x6E8OxVC0I9sqh2xJDBl/uCk7ZMJo95yHxsS2MrWP26AAoskb3WS7hPfcSS2OFR1aCXJ
 4lO5QQW6MWJCCeEXqaNuukOS5RwkiwcOxQsVHdeJizra4pOIwtRl9hV
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:23 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> A later patch makes the return of a write delegation wait until the data
> written before the last close() under the delegation is on the server,
> since close-to-open consistency covers that data. The client keeps that
> data cached past the close(), so to know when it is on the server, count
> the requests that an inode holds, which nrequests counts, in two parts as
> well: those made before the last close() under a write delegation, and
> those made since.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
