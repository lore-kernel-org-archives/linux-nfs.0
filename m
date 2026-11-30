Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054400;
	b=4CYfYlTkVpE2SZUeZeefFepJy7yAoboE2yW2qAmDo700LqI0fIqEmgS7/on8/mSBTj5z
	 p42qxorw0caf6F36j4/R9wS1Zolt7LKzNqHuZz/CJJqP4MuIfNCrITUYZQYtKKjT869l7
	 pYWJGt3JYJ18K5t6bjklvKyJxMRUlO+11hScmCVFJCdV6kQZgs6N9LMD5qkhJIuXBYs1s
	 ORp7nh4tQRooJmnocJjcXJr36Yb4weCRZflt2HxSqBiZCxTB1FoXzUefUJbmvOxUxAIvw
	 CPnBNwT/lhvzKrRHZuQ/Q0NIX6Fd6zays0ufTiFUje4cBr3tNuGtEjaS+DdT3Mh4Iag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=xRoGrIhYodJ6stVrINa97MbZ+4MjTqBmUB7bOVZiRVM=;
	b=vitXdF1+KiDyIByZ7dCq8xshUoAp3yVi9Fp0L5zdjMfmLTI7X+TN12yQqXYDHiO1RW6v
	 hfab3NgzbuTBxyVViGlDoRMiBOe+DUoEq0nEpoz6mMta7LuI3kdOURSrEJYrdHhpjm1Ue
	 5So0ErF3I7uLvLGB0dfppbAFbPyRUddGwe2Kihe0LMxbABBbfSZeX+aXfW9vzdZu2kYQ1
	 j7TWOI22CQO1dlSVJ+Rv0pHPvQJrel5pevh9jgtoAOUtM5F+1VikXj1NViUiO50bgEMuY
	 QbEp/zUFOcMVM/4EPl2ZNO6jPcDs0uJKOPs8mSguAmq8tLLZhxPNoka19EWrZxEu+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=RnrSZiHT;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CB8606A31C
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CB8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=RnrSZiHT
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-5722bc8ddc5so3603598b6e.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 07:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796054399; x=1796659199; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRoGrIhYodJ6stVrINa97MbZ+4MjTqBmUB7bOVZiRVM=;
        b=RnrSZiHT8IIb8Xa9KXixYBoC/0qcxHyVQz857xYdNngh4OfEwJeZe6x3nRIiLhoB5V
         vtYiNoBnneNMTynKQB5W078kiHMHpNoPEbawoCcdeB0Ih8NIwuSmQnAGk4pKdFm40yCy
         9315mfK9AShAo0yGoXIA0RgjytWXfwINgzLnEcG8/+kJkpYFeB/VU28z38Hxcm8Vsov4
         A6oCIs9Y1qSD2ocRcrpOHi5XfK+UXmrS9eVLglZHLWCrsGjL3h9b4j48eS1IqTLsf2Zm
         N2ua6Gr21rWtxADGq4/xxm6T38fOMMB1KtJMPOfPRKTEVA70kP79BXat9D3X0hBeJ0Ao
         szmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054399; x=1796659199;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xRoGrIhYodJ6stVrINa97MbZ+4MjTqBmUB7bOVZiRVM=;
        b=UL22QrnK06OpRoG1c2ArN13TUzVcdCpeI86hrhwMjAtAlYSw42A/cN+nYNxhPXCzUb
         mTvqolYD7TCwMAytgmgu8Kld5T630YA1QyH7TPCercpHtDXaZxXOVh5zTN+lBLzFhaG0
         qyVUeheMePp1PWAjMkkkfEZOVdwprlmHmiVcu05/1DJqZQ6Fj7vQ4dijR1xNGwoDG2Ai
         Ch4VDXLhdmaq1g8+fjTbvAmve1q6yVDpCLPDU6aBSyyZaZpYxEIssAoIFhhZ7+4omX8z
         m3+C6KW9D8flYTmZG4/cbmq+dYvf7KqChn/k8uHH32EkY3LwFCIJmdpBSNyxeva+sCt/
         Oiqw==
X-Forwarded-Encrypted: i=1; AL+hErGKW7uHSOBkCx6mMxKteRYfrR4XY/OBiZM9X2e9Dc31Cy34AKa5NYRhe3jOrhjskqKVW2IQhjpi8rM=@vger.kernel.org
X-Gm-Message-State: APuU4Z83G0OU7qHVAqrcDuIsmo0lBpShOPgkvbapfDsjXFJdatsBzFcs
	vSBckzY9/LqUG0oNWEp3DcxyzEmzIXBgJA3q01uB4k6Rdyel4Aua9809lSamPtvujU4=
X-Gm-Gg: AZFdTZeGyeIINt3NuuoZGK4l20vs3l+dbW87U64XMwATdN3Q3CkgkRNhUUzHss3udBZ
	Q+u9QcXLhInN/w3UIOksdJMnEIRsNH0QNHDmyjFDF65kj6VOEdPplhW0YQzK1Hd/9ZVThSeaRF6
	fDJ0dBHSqH2BCOMSIaBGZlKIH00naBNXR7El7pZ+fInfvFoUT8nA6f6rF7q1s6qk+LH6WxwKJ5x
	70a5ssYA02AXNIvK8yXMwGTF83o5YSi13fWuz5SAKx8CWodSToq3CkNMTw4Y0/pwGcP65d+98n/
	KuGzN52FO3ToVW/WRG76zSMGGzz9dnr7hB4ZvzwJMc6PVtOFeQZTZnZsE1iVtCdjP+69K+77U9d
	FLC7inPaWyGl6k8/ZTKrV5wFTHBaZwq5HaV8mD0oHnEf7S/oJJTt+0781iV1MGGFg15bjKOpJmn
	lYpy/aAnewT3c9opD43YuNnIqUGFcXqCxD3RscArvPVp+uhKkUZ5jCKxFyQrJc1i6/+wKfKBv1Z
	b6Og9vgFu08JBCOKT8/h8LKQle04rmc9pWCNzUWx2YI0nKTe+LjK5kJ45cOzJW+1aLG47q+/aMG
	FgNlO/oE89K9/zSaSUnaNLFhMkmYk+MYUg9O+dtmJ/2zT0tw
X-Received: by 2002:a05:6808:448b:b0:4c4:3997:ef2f with SMTP id 5614622812f47-57a0ab2d94dmr33873164b6e.17.1796054398553;
        Mon, 30 Nov 2026 07:59:58 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34763004sm23875383b6e.8.2026.11.30.07.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:59:58 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Benjamin Coddington <ben.coddington@hammerspace.com>,
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH v3 1/5] pNFS/flexfiles: use the MDS for locked-folio
 writeback without a layout
Date: Mon, 30 Nov 2026 10:59:56 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <24A71253-59C9-4424-8028-E35CF258B5B2@hammerspace.com>
In-Reply-To: <f3147ee9c7cedc5ab9f43befac8057706e80f6b5.camel@kernel.org>
References: <cover.1795122899.git.bcodding@hammerspace.com>
 <81fea5dcd8feebcf1590effad8b96648b288bb11.1795122900.git.bcodding@hammerspace.com>
 <f3147ee9c7cedc5ab9f43befac8057706e80f6b5.camel@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 28 Nov 2026, at 19:11, Trond Myklebust wrote:
> NACK. The spec is misleading, because it says "the client should not
> send I/O operations to the metadata server". That ought really to read
> as "the client SHOULD NOT send I/O operations to the metadata server".
>
> I.e. it should be using the IETF normative language.
>
> The point is that sending I/O though the MDS is likely to be
> detrimental to the overall functioning of the system, so don't do it!

OK, no I/O through the MDS while the flag is set.  Then how should the
client recover when nfs_wb_folio() has no layout segment to write with?

Today ff_layout_pg_get_mirror_count_write() refuses the write with
-EAGAIN, and nfs_wb_folio() returns it to nfs_updatepage(),
nfs_flush_incompatible(), nfs_read_folio() and nfs_launder_folio().  A
read(2) or write(2) on a blocking file then fails with EAGAIN, for
example when another open context dirtied the folio while the layout is
being recalled.  That's what happens today; nothing retries it.

nfs_wb_folio() can't just retry until a layout comes back, because it
holds the folio lock.  A bulk recall can't complete while
nfs_writepages() holds a layout segment, and nfs_writepages() can be
waiting for that same folio.

Should nfs_wb_folio() drop the folio lock and wait for a layout, with
its callers starting over (nfs_read_folio() returning
AOP_TRUNCATED_PAGE, for instance), or is there another way you'd want
the client to wait here?

Ben
