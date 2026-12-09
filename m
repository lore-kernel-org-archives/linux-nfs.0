Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809889;
	b=Fw5tHQWriR/ANyXZ/MPXCxZR55O4FLrCI1zMEPhzMYdLyLRHRuIXIT8OGMTWQbJFU4SB
	 +djbGNhrP0W9fkpMc1vWuvXCuZZe+Vj0AUUmNVyjJV6VaMmgotTGSspLW5TyeeWhduf+M
	 VktuHLMzcCToReASSpx4Iv+abfCOkicxJIvwR8NaL6mx3VkELIHF8BTUNSNflvvS5fW4g
	 0/AFv8OJ9PO8Y8ZD/L7xHdYZb9fhi1Xsgb5NfM4AfqI7D9MVMXAOl0hQN8+MdlqvgNL+l
	 vUSFlcYxYZy1qQl3okubH6+ADO4V3MKOw8pq9QQLpl/+zvgjQXrkhIsrwizwnd6z54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809889;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=KnyUlZSqQeE+jy8ieerA6ys81SjFOH77QxFrl7Ua5huQQjomBDlhM1/n8ETIXhU1QW5E
	 yj8WYHtt5ALxOkk6M7dfnm5aM3VIMsKIQB75mjAR5iaC5mcevT0NLgioxksDOyCVxrUgG
	 7/RtjZ4JrZD3296egyTJBQrpA+TjS6nlOZvUGAFT8QQwiO51/NjKsPkeoqZdw5k4TBLfY
	 9CLCs8GjktNOIx7OkVj2Qa6iiDG41foM7ztMpYvAe58O4gSlOb9dil0y36mA2Ga6CUmMy
	 WQ3Z8ilA4T6R6hrVvDPasbW0FVadYcU/KYEvwDLZdCFhDVetifKuOipNezgFqPAKwXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=e9EIag7y;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90780606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 09:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90780606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=e9EIag7y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809887;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=e9EIag7yIn0X/n0s7A8FeBXdr4gX/JWYnJBsMZjuIE6RYQQZl/bA7+ePgC6ApYnQ
	et+43QSUynUsueyHoociuU6KCMpC9t9YrbiPZIG+zdv/mo3SAUUbwoSjnRS3neBOcVZ
	n927UiB7TL2QgH5gKhA3VzmrRJx6YGjeHT6N7dBo=
From: Customer Billing <support@mslogicmx.net>
To: linux-nfs@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a370f62-ece96ed6-b34d-4b32-92a7-cbbbab5f9092-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:51:27 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
