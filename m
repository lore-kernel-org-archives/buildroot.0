Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D34F606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n6fz+6Sv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MLeNIhWj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A61D40C18;
	Wed, 23 Dec 2026 22:57:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XShnli2hNLRF; Wed, 23 Dec 2026 22:57:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D188E40BF4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066662;
	b=gkHGSRPmVBfQR8SuqGX/9hJmgVPmvitlKoHDVTsQ0FimiEFUHTcbedc3i+ebrcOB9cxZ
	 vemV6k8APhQHWumf0G9lf9gFMYnhn1buA+8zUfe0HWwdpINzs+ue3YgH9zNa+t8YeDqGj
	 IUNYFONltI8MaZKS1VGgEgZxCN1xh1FWlDTWjp05ETyfqAig6/68wyZh6cFiLtIhGX28s
	 caPe8Y4FisY+L21PCApPbZ2emUuTCJM9huBZa7Lp6NahffTGdQCq3JvobXf/SklueHUU3
	 km9gcJEkOdgDOz67TSrWDiI6tkLIhYwARqmXAaR/lL5Ult/sM1x/aaRRmNQhej9eIuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KE34/L93HyhyYn5AkjcgK0EAHSuJ2+cO4Uq1ebmxlaM=;
	b=nNBQaXN23P4NuSI7MJ98Z2SDVbp+cP3eD4nBBbUroQEWrWu5jzUtd0acy94G9B9qrWXG
	 6Zdto0VCFZAiCWd7zlnF1gF3+AFK8YBhSZC9YGVbpDDXLsHFRL29H7rC+BznVrzMowWlN
	 xjsYWWAgfKcSbjk6ihzGAJM9frgMtpkZQ1Fv68U5ZMuB/n9s6/ZBBFZzilI+L95ywgDVO
	 XZXVzDSbvlSTJaWSJcy1inmQSDC3Y0/X4LMJUhTkNEhsPvbak+SjmNfbqZ+BQURLMk74V
	 Hm/9mRbaGlGetRkWc7XjClr/U49fg90Mnv2xl05OuqEpISmeTsL+/2cgxxzENXGXGZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066662;
	bh=KE34/L93HyhyYn5AkjcgK0EAHSuJ2+cO4Uq1ebmxlaM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n6fz+6Svlql1eNhhRgZD4uG7jMStEqUgStzdQnnJgwQzaAtAJBJbSmYQekjjnun9K
	 vyOmr1JfgbajIS1O+NUHZSMRjQbMYdlw5hGG/xb6/Tkbk8QiHK1DZrhhnjGjyb9IeC
	 HI9UbmNeGTu0VvODE6K9K4yg5Wns7TcllWsWr8MoSTytvVuPZ1Yp4D+IT/bvZDnWfr
	 ZI5kbCjrnRD881St7ikvJ778si3bZ6DDOhB14B3Q/QhmYGENCFAq1C6GtkM7EcilAK
	 sQutX5P/+FnU0Lw85Irbw5AioZnomA9itD4eh4m2+fY+kBs0qtv2BONrmEYO12iDgb
	 weqwq7ZYtJJJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D188E40BF4;
	Wed, 23 Dec 2026 22:57:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EE692A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7094F80F36
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5qUaanQZ3Fat for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9B16380DB1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MLeNIhWj
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B16380DB1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:39 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVH8xShaXFSE1gVH9xPwXA; Wed, 23 Dec 2026 23:57:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066659; bh=JW8sLzU5SjueyejJdGla6HSbuBYUJzTcm2cQVgEINjw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=MLeNIhWjaOZMOiUrSOmY+SnNrM9DY7hEPar1f/zE0rLOdobr8r9JIl0OulBVr9mqh
 yU3lddR30ke788PWQvmgUuW/9lKs+QAPAs5Q2UmXAyu9uykMNdbxYgZxSwjky7KaCb
 YDmLRhe2MWf10FHW5x3v+LBgmwBmMF4GGsY0uTqp0++dKEzy/KtT9Ba/QovhTYfvVW
 ulotKnO2MEKVeei4fJweEXhyEuP3Us7NjtNcxYUs4lGQSs6uvM79OgaS1sGIktMdUo
 jBfHTC1mdb3Nh5Pz1d7DBNq0GQc9TkH36MD+wgXESqf1NgBP2knyUNFj0pglH1t2bb
 e6agjypJJ7nyQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <0569948d6c6da448d01c4513c7d53a29306e512c.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <0569948d6c6da448d01c4513c7d53a29306e512c.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806665927.962175.4154160660693189589@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEybUYgVxw9AwWz61oLOiia+OffxhH0siw8UYyR4fiEPavLFxUHyIKmYTWn9CK2wasYVWMvFtZN41bb4IDXgtJqo+WNiAdZEA6ygI/Q8SUdmRHTNYUnI
 cchAKmgD8LrNANKi5AYPHUAsUitp+pIh3wEb5mTbo1JQeycT5w7+Up0ZLv/7H2ueQaGkvpgyO6TJPmFf+lWBOaY0rkCqrxPk0OcF+0h7pGvWre42th9nTkqY
 huryqYpu4h0YFqldf78GSei0LeHJg2DwrFziA/QZ9DE=
Subject: Re: [Buildroot] [PATCH 19/29 v2] package/boost: headers-only libs
 are always installed
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +config BR2_PACKAGE_BOOST_HEADERS
> +	bool "boost-headers"
> +	help

I enabled just BR2_PACKAGE_BOOST. olddefconfig selected
BR2_PACKAGE_BOOST_HEADERS and printvars with the later positive
selection patch showed --with-libraries=headers. I also checked the
installed headers in a Graph build.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
