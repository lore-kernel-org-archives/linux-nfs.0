Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137160;
	b=cLnfox4s38l0W517ynzcCXPP7EAb2KuPUO/CY1GNjQf7Yy2Kql+1mZsPTqfMrp0YGwCS
	 3Rp5zbgJddQ+VZar++pGwal7SAPx8oAMFn9HZLQKp8C99guduJXbTQ8qFMaiDYB1Ij61A
	 cAxL/HR2JL1yCjpWapmfVcoGYIw7vJDahdJuRapMYFQ2pBwReIx1souSI5Ky80RkF4w5E
	 ioK1V42Q8pCXT/X1i3yO6TnqvBDZXv3B1+ptOPbG/Vbvv6AEMdQTLeQZpeai8Xox1Aau6
	 jQbnhaOswjnJjA+NO8nVw1WErbZuAEuEB+CuK0LwMQ3xDs1A9uUuO56mjHWkGpxV4Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137160;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=T6U5bZFsBbEeB0myJFL7otGxVGURcGUWjvpV2i3UP6A=;
	b=AtANe4bXAKoVo4V1Y4E//9K1Rv5ro8tgDpKd2E6Bnc9NJK0t4R2ToZTWtnRBQNPIXHZp
	 XFYDwQi4JHUbHXN9eSCiEHMbOR7woi03+Sva27WH9PuXvm721FI+HvC29rmD/0nBIa6D/
	 kePdTK2x628xObIqXPBHcue/FY+e6NmHXIFwSIFCV9H76zWx5b4KmwS3neLyp9UjmqEzp
	 UxoqBGxF/z9Yit35Z0WRUGzCYoalc3vm+YPsIYICHdVecr598ip1NhxVAGZXMGEYqSC9/
	 0zSTbV3NkCiY6695wy4pmDL3XKbVL3x58Y3fpVeZpC3P6pz9NJ+LLgWRHToWDxie+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XYd5lIKY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20363606A31A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XYd5lIKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796137159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=T6U5bZFsBbEeB0myJFL7otGxVGURcGUWjvpV2i3UP6A=;
	b=XYd5lIKYf4FcnqcTySo4sb4ckkZH/JlcICfqiPS4J3GvVdYrVFSSKOZUwyRZS0ZUgNS2Yu
	dWr1gbS8mXNMjlvwZy/zCfx5XIJDvRzKJgVW/REcjCjoRGfHMrrYvlfP6F+XkJyY9BV1Hq
	QIo9+mdVTc1br+gPTICY2DVt86dtq+k=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-625-E6jYOoZgOrCR8yymkgv4Ng-1; Tue,
 1 Dec 2026 14:59:14 +0000
X-MC-Unique: E6jYOoZgOrCR8yymkgv4Ng-1
X-Mimecast-MFC-AGG-ID: E6jYOoZgOrCR8yymkgv4Ng_1796137153
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7BAEA180A9DE;
	Tue,  1 Dec 2026 14:59:13 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.remote.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 54CB030002F6;
	Tue,  1 Dec 2026 14:59:13 +0000 (UTC)
Received: by smayhew-thinkpadp1gen4i.remote.csb (Postfix, from userid 13752)
	id B872F5D1DE5A; Tue, 01 Dec 2026 09:59:12 -0500 (EST)
Date: Tue, 1 Dec 2026 09:59:12 -0500
From: Scott Mayhew <smayhew@redhat.com>
To: Dan Aloni <dan.aloni@vastdata.com>
Cc: linux-nfs@vger.kernel.org,
	Hubert Dziedziczak <hubert.dziedziczak@nmc2.ai>
Subject: Re: [PATCH v2] gssd: check the machine ccache's TGT instead of a
 cached endtime
Message-ID: <aw7gwCDuSd3dmQWm@smayhew-thinkpadp1gen4i.remote.csb>
References: <20261129090414.2057668-1-dan.aloni@vastdata.com>
 <gep6cknlmgiqgoe3zifzn5cnw5sh4sh2caolaykivk4b7tq2jf@jv5pddpeqsme>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <gep6cknlmgiqgoe3zifzn5cnw5sh4sh2caolaykivk4b7tq2jf@jv5pddpeqsme>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Sun, 29 Nov 2026, Dan Aloni wrote:

> First send has included `tools/nfs-fh-verify/nfs-fh-verify` which is a
> built binary that was added in commit `c1f521c4f7e198c`. Better remove
> that in a separate commit and add to `.gitignore`.

Sent SteveD a patch do do that here:
https://lore.kernel.org/linux-nfs/20261201144930.369297-2-smayhew@redhat.com/T/#u

-Scott
> 
> On 2026-11-29 11:04:14, Dan Aloni wrote:
> > gssd_get_single_krb5_cred() skips the keytab kinit while ple->endtime,
> [..]
> 
> 
> -- 
> Dan Aloni
> 

