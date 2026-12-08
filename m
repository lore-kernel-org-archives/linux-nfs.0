Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746513;
	b=JlXSkMhP5LbwkKW5hjE4lZAAAbCF3bynB4CITCIkjlGt1xby/tItzIpfBNJ8bJBZTuqc
	 5rDHuo9o+5bNTVPxxgXgPkuVRQM5bJCxvDHLB5RiXJzVmSeYZ6XyPFhtBQmRzpX/M5D7+
	 gzykQhuXiQTKsKO8Hx683ubeJqDWiyYxEr6eW7Nk9Qs897+atZaep8r55dcMJW+TivPl+
	 UDV3xo2KaS45m2XCwZec8BmUf+rB2F8aDZ9jBY9TfMUxGuXcM2u/i0sF3x1+VxCOpsOCZ
	 fO5B8HyHjKgS8gFeA5QikBqFRr2st6dZiGyx+gLIPJjeuZgWvf/NcdEyJozCT16CDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AxE8jApA3UO+H00wEJV1EmXpwkTW/d8XJP5tYtgsLK0=;
	b=rvXt2aQIJ2c1PuWcf8e9iT7nommGwC0TEBtyLI50+/6Jl7FqA12VFrnSpo5JeYvaMZ4A
	 sGmn/I7rdwg1+0HJIQ+wY+cMI29sRPT8G900EDEWA/tVXEbBPJ7eOmBFgkpcMbXTlQdop
	 ttl9vp/jS2SLZ+OawSqGmjVIVnNczUFK0mjq9XCeJUiX9R+ijm9NhUjV2j+Du1f6aeM9w
	 NhmhsZORHxlbzAkAG6G42Hmi1uFIFRDZVevAShHK4HmDgx4gXrM538sSqNTSq5CI3swmN
	 RYkDMnaj7XAkyAWcg/hlySJs8MQX1ECEc1G63bKAR707eZmMCoswy+jmRrvjGIIpZbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=fHFh5NPk;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104FD606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=fHFh5NPk
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c03f0e077so1298615eaf.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796746512; x=1797351312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AxE8jApA3UO+H00wEJV1EmXpwkTW/d8XJP5tYtgsLK0=;
        b=fHFh5NPkhHVNOqc80vZebY/l9Gt0jHldescw1MqZlE8PMujQOakRKeotyT4+JDMvk8
         kVs2TTgM4klRh4wY+NYpJkxGy9EpM/fgUHZgRqjil3mjZBgRPNPf2MYpmMV5f3/dZt6z
         Zc8YnC2XmRIbzzauJGf4ZuDU870SZBq/H95I9b1ajQrqUoklSNPTYtt4wSy/y2ZwvBRz
         FC2/RIrpCw+4KT404GoAeizsa+iqlu5bpzaQm8A//Tj86clY3bzKxaML0TxUgmTsW+62
         r9hTW3wLZOXI4hiQppxxmVFdO2mPcc0MtQVnsq/SHuJo5qeAQitKT/4pN95AovUIrB/q
         gd0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746512; x=1797351312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AxE8jApA3UO+H00wEJV1EmXpwkTW/d8XJP5tYtgsLK0=;
        b=2X6ESREeUO0uoebpRPgjroSVQTGfDR0qS8Kglt/yobJDsKXV8+KDQ5JesvPbU5RxwL
         HYYf1NfhXFrAEWC19qg24HKrxC7tccsyprTPN/5BTHptMGXwzCc9bYcG5B70oVAqlcIN
         DZVJ4bKktCxEV7eZyc050t2wHY54WI80RqMRnPequOr4Qzgb5C/BzGbjp/BaekyOAmIi
         c1ZCBGJ0nqihKbwmHosPybhVKSBHJTpGX+9H2nHRiEtMB6+fGRpjjg5xoWr5/9NP6vwi
         522nUrvdmf+eNSy+eNKbN6zJl8+OWIb5VyK6p1coxtL/YU4+gRVN76PbGvdLkaVxOTH9
         Urfw==
X-Forwarded-Encrypted: i=1; AL+hErHhojpbjaMEkf7FuWDt/icNyEapbf5H0x1WECURvrofS2TpgDpJTVSxsF34+2dI7OHPyToIpbcjrGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qIQmtlSx+96Tu53v/uMylmUDjmo1UpXhuQSxOteDq0KAT4p2J
	vBb3JdKAW0tfp2TBY6NyRPcqOA+O5ZIcs+awC2wUdhbQnCYo+AcmpsMQnLb5tdriz68=
X-Gm-Gg: AZFdTZea76BB4reOjLAl1DgIBhN0CvhmxlFyIqewTnlUhNhfNADrQ1dkdwpyT1eVybZ
	YyI5botSgpPrr+mnvxTsHxRc836NwG6azZ+oNWBwt1XijlvF5DR/ezZtjdj5/oiSPHz3By2Gprt
	Cz0CkXwAt6kqW4MtRUzkD8xTj6GmJtk9/wK1JXQSfrHXJB3urbbmlNixzST8Z4t0leIl2YiCUGY
	j6PkgFR0F32YwcXVdfjSwP5QUYj1gKYeWh6kP00h1t0GNt8uSS3rkU+V3OUb2okfrwMzC1KTjrG
	F9ru5RHR//wMNkubgD8K3bCJWSnE69HCZX5cJlIEfjceCtuUxV4eFL48Qn/PQnPhc1g29S3GRu1
	ZNFLqesnPKNH/RAZSOruQL4paIuD8RZlWwSr/3IMrySAs9lUCG3b+WRgUTe8DwKTPcNm33KD4JT
	+BSkN2v0tMMQtZU8KEHrpYZFGI7Nco0C+3L3xZjGXnD0gr8u2rYlDfc6oDP8ldyyquqRN6ahM+O
	oTGtmEEIXpjLGNRjQb8Gh4qRmr8ST8G5bm4skM0h7ZidBmww/we3b5CwvXgrExL1CjdMMDYy6iX
	J8b1k0MCg3PPWGqYzhNrgrhLL0yGRJOzC/xG4/dLngIF+DEQpOE4YuhhqF4pvLtiZsJtH5Pk
X-Received: by 2002:a05:6820:c602:10b0:6e4:1587:d2b9 with SMTP id 006d021491bc7-71c299e746emr49517eaf.35.1796746511889;
        Tue, 08 Dec 2026 08:15:11 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312e24sm14329943a34.17.2026.12.08.08.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:15:11 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Qing Ming <a0yami@mailbox.org>
Cc: trondmy@kernel.org,
	anna@kernel.org,
	olga.kornievskaia@gmail.com,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nfs4: only remove switch members in nfs4_test_session_trunk
Date: Tue,  8 Dec 2026 11:15:09 -0500
Message-ID: <20261208161509.621435-1-ben.coddington@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208132521.1098556-1-a0yami@mailbox.org>
References: <20261208132521.1098556-1-a0yami@mailbox.org>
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

On 8 Dec 2026, at 8:25, Qing Ming wrote:

> A malicious or compromised NFSv4.1 pNFS flexfile server can serve
> layouts that name 2 data server devices with overlapping but
> non-identical address sets.

I don't think this one needs a malicious server.  Two ff devices with
overlapping multipath address sets will do it, as long as the trunking
test then fails for anything other than DELAY (a connect timeout, a
server-owner mismatch).  I'd drop the threat model from the changelog
and just call it a race between concurrent DS connects to the same
nfs_client.

Leading with "a malicious server" tends to end the review before it
starts.  The client trusts the server it mounted -- a malicious server
can already hand you whatever data it likes, hang every process that
touches the mount, or wedge state recovery, so "it can also crash the
client" doesn't move anyone.  A race that a normal multihomed setup
can hit on a flaky network is a much easier sell, and it's the more
accurate description anyway.

> +	else if (status != -NFS4ERR_DELAY &&
> +			rpc_clnt_xprt_switch_has_addr(clnt,
> +				(struct sockaddr *)&xprt->addr) &&
> +			!list_empty(&xprt->xprt_switch))

rpc_clnt_xprt_switch_has_addr() is the wrong test here.  The only time
the tested xprt is already in the switch is when we're probing an
offlined member, and there has_addr() is always true.  I think testing
xprt's membership in place of has_addr() fixes it without the extra
condition.

Ben
