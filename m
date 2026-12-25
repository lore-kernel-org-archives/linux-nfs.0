Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216785;
	b=PJjD/P8BZiYqdFTPRym23pLZp+ZtOK/zUBSIr2cO+jaDNec4A62/jGESGZ1Kzn831PnN
	 rO2dVIZKYjNwy31NyKHnddUGqOWTFDTPggRIK4UXvALcSHXJCwWbCjnrkN+/PhL9GWYV5
	 f7Qq4qLxzB1/GlvQNct2xxlb3FWSaKO8jzLQmN4RpJ0SnDtMIoyLpUt7C+AuIoMP1LgW4
	 0SwKMhzehyFjhZpha99FL1PBVL0V3cOAxjiKjTbBU9NJ0kgAP5YM23m0flMGpHvA5phCt
	 GPB8+6azu3iu+DL4VzZ1ZAlZFA+CryZFkIQx9ZeFBEnZ0w3//DHFLYn1OSpTI8qSK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216785;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=7CB0e3KbXn7rYJ6iGfLoasBeLzuNCJzAOa/JGmycFQw=;
	b=pHJOh7DPj1O5PDCco7X+G/SUxVqfs382vttheYzNRxrvjsH3lHL8fDkFLzKyApunljJC
	 Kbyp4uBpsw7KAR3ckSLus5N1LWpO5otIM525y3hZuv+iweVart0fnRlHMW3BH3VySfkvi
	 O+DB02/0eKWWm6UHQOzY/2gaBUtM4mU3jfSgIVpPE5ahIwvmmuFf03EYdtoQgQQMjZhQd
	 EAPIVoiS9BINieDyNTm8LV88nXCp4Crp7my3V05qtiugF3FXSc/3i7MZj+80bUCRdb4++
	 10qVucDi7xpeHul0mhn8c563uedFHLVi19xtJ2G53Fb351Hn7t1hPEDPEFU/ioi5nPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lLq/5Sgg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30818606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 25 Dec 2026 16:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLq/5Sgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F1E1F000DA;
	Fri, 25 Dec 2026 16:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216784;
	bh=7CB0e3KbXn7rYJ6iGfLoasBeLzuNCJzAOa/JGmycFQw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=lLq/5SggFZuWydUjmfryK0iklAVIIPLoaH0Mwgz8+gCv5RArleIGOfsg8sjShiM+c
	 8sfh3F1yereoNDwRple/X7d3uZjzDYD708lTAuy8YhXaCrEE2GiX+DjCCQ+FzOr04t
	 4XhUJjAun3bclmGCf3GWTy4XEqnrOSjqPn+kju3JFJqHQCh90aHAdEQtOuVTZ3fCKP
	 x9ouXaFTS+VTxiKi7Xw1fWu9Edu/P4rnW0KVqWuKejoCscTdWtqnMxCrzinX/U6fjq
	 HKBc30mK7cyv43uE8nQxA48ia/nVrupdGQUqsazMQQi3Ur0Z/G91/KoWNuDoIYPWMI
	 crDFo24y6no4Q==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 6F007F4006E;
	Fri, 25 Dec 2026 11:39:43 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 25 Dec 2026 11:39:43 -0500
X-ME-Sender: <xms:T5wua52t9zExL8iq7YDFTxFW-r5NA_7eakobmJcxDpCQkLvXYaQzdg>
    <xme:T5wua67NutpQVxTxeGeZe55hU6vTSICU0s2tnIfefMgjO2muHsQSdbHZPrUH5STk9
    Mq1wzkXZOxOoiy1wffdgCWv-i-a-dukrc6_HIc4mhWd1wrnTErEfww>
X-ME-Proxy-Cause: dmFkZTFYon9Eu+V8Jy/Om51dVepYBVR9T9bpQL2GdhEhwifyEdz/U999lXH/g+1rBLQ3Zr
    c09ggl31P11KNp5fv+EQpL8RVoHfJ3QWaTgcoJfhkmB6BlsotNlpWGlE3U89sqM5S5qyX5
    4ErP1voYHOOzlIwZWbzFsC8MiOqlqsbMzmZHfjTlC/LBTkukTbz4q61vG3Ev/dWBHGmtVS
    faalVOfzSqqhQdLNAVE5xXU77OUPUdlEAjVfMtiQ6g4ZSl8a0BE5Hi01eNtCa71puf39hE
    GbA6nQ2ne8q77EByHtKvnzflNBTL4gw4evtHN+EQxqqNz8UZBOYDaEpdytJD59OEs7iHtR
    wUAQq02iSk0/WU6YrZQwo3Cghto3cmyCOb9IWWY8lG27ZXo78RoBMw1obY+C08cs4tbmRo
    1B83uMg/e3tdBvB3vmVG7sigf39VctpFIXoZVdeqVTQ7yPbgG7LFaxfbbN9EftQqd4QXw+
    eSzbgjqEZMr97IgpV2F3IPvXRLUI5FETVC4up7kb5xUjKP7v0vNXfn6Sm5jKFf1MQ7Romt
    pt6uXTN2RgAIrt74ewJeVhkmYM0k38HrPAMbThVj9oLrCCn0/3wQ0Q/DR7pmlD01jVrzF6
    hP4z8lb0W17luV1INVEp4N2IcwtfMn63ldCaD6oGr8aQewTCYPH10Nr+6lOA
X-ME-Proxy: <xmx:T5wuazZqH_FD-MjGtPULR8tXChSIdedpedtlAKWQhpcq4IBi_GE8BQ>
    <xmx:T5wuaz7nNSeJhBT8H6vrSdjdbPCwXsMBCZHMJmoT3-7ut_4tLEaUiw>
    <xmx:T5wua2Dm8kWFfGHnG1ZC0oNSWRjtODsIdUg9MA0jWElfqdD_IrvwsA>
    <xmx:T5wua5ew4qfOVmmj-Jg8iTt0g1LLef5LCMhYCfHu0_9YL-6r1MSPzg>
    <xmx:T5wua1IimjkW1GCnZqqFjtWfsu9lxfF5XIrL4wQSF30rXG9q-H1Mtd_A>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4ECA178043A; Fri, 25 Dec 2026 11:39:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AnEHeCRZdlT7
Date: Fri, 25 Dec 2026 11:39:23 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Zorro Lang" <zlang@kernel.org>
Cc: linux-nfs@vger.kernel.org, "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
Message-Id: <5697cd18-23fe-46ff-8bae-1b594dd39f23@app.fastmail.com>
In-Reply-To: <ay5-pnYz8mcdcIu0@zlang-mailbox>
References: <20261224134238.1266498-1-zlang@kernel.org>
 <3331ce4e-4f3f-4917-972a-2d46a6408429@app.fastmail.com>
 <ay5-pnYz8mcdcIu0@zlang-mailbox>
Subject: Re: [PATCH 0/2] Fix NFSv4 single-slot eviction/OPEN deadlock
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 25, 2026, at 10:21 AM, Zorro Lang wrote:
> Regarding the new-session >= 2 slots check in check_forechannel_attrs(),
> I'd be happy to look into sending a patch on top of nfsd-testing if
> you'd like.

Yes, let's close these gaps. It's easy enough to do.


> Two cases come to mind: capping the thread ceiling at
> least to 2 when svc_serv_maxthreads() is 1,

Yes.


> and what to do if a client
> itself only requests ca->maxreqs == 1 (reject with NFS4ERR_TOOSMALL, or
> allow it?).

NFS4ERR_TOOSMALL.


-- 
Chuck Lever
