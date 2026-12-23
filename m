Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB68E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BhmHINQY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JvXBY015
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87E444062C;
	Wed, 23 Dec 2026 22:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GaBNNhI2vOk6; Wed, 23 Dec 2026 22:58:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ABE864062F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066690;
	b=bVBbu0jQ1753o4hAh+GD/kHFfHWOYresuJDfMQW5vdzqU2skN6BWYuu6zkYbWywe3ViB
	 ucKxY2DIiD5eot9BMnDbL5CkKHwoVo7bJ8jeWHlUt4xfUHeRKS9komiY+3PQBzoTdhR4p
	 ClAceYTjBv0Yg1ssmGzYpkUL/mVgJOCBvxk//athaUje08qbtvXSEoQ6C0+u4sdrMP60a
	 BEVjs5t3j9JtZIE3Yte0d+yYSPLoBlFbIYXvkmekzC3a0Y1aAurr4R/rzC5EOio7T0zAI
	 r8IKauVkx3ZjvjfsPR8WKDQP0wZLYYV0o8JTo+SbXuiLoZzlXZs9/JlEitIi88jT1Cw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pv9reiW8AWfnEi6NS1JQH0tfKzH4OcHA4sCChsuPj9A=;
	b=clnf/TlGBByGlqNRKMHcaYEg4XkK3d0FwuZwDKeOoBh4JKy3L46RnCISZuiED2X2+B5r
	 ZJWRJEkfMzq8TjU4EL4nWIhl7QufxUyOuKusKBSaBOT21bpSpVp9L3RTsQcpR45v/ha7i
	 vbaQ/eeydg5SfgZwZhFYGjKFuVDkePzGERBf35n2NUwxRwAyl4KCKFvsR2Up6ZDifhJrq
	 wfnGTATA/AyUux3vxphs8jSfM1/gJDCvTZ0EVUPQEkhiWRDwaqmyxPRPmuf3G6oqBaBzf
	 unZ+j5GF/fXewEnqm09qt/lb/vD6IazXJtttPTIM6NGGGu92RHcprKRV+GMPnOw7HFA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066690;
	bh=pv9reiW8AWfnEi6NS1JQH0tfKzH4OcHA4sCChsuPj9A=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BhmHINQY9nmDGzsmPT/fv3Z2gg02C9avl5vYdDMlmziosR83s6DIS2+xUKSmyoPbF
	 leg4CbUSEOYWpB7yE+4WdAZXeBXvHbUDHgxDDDTJbbIRnFSLrkUU4aO4Y1crGk7hD8
	 JCqlPKd0k7Zenp48kvJsp3Jo4EV57Ql/mhYGyPdfH19ici4GQuyhK7TxLUBXVheWyN
	 Ds+d7QUKLZ19qRTc/JLdDjZpv5JCIBgQ9qnSttJmj1YbyVeio3fhPpitURwWvkz00f
	 7dQGCNITpxM80OvDPLBcDappnilWlwObrjNCSdnnvz2R01BwkdbDxJJBZRuR+qeurB
	 3fT/nya9MUZCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ABE864062F;
	Wed, 23 Dec 2026 22:58:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B6F062A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A8AAE40124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5qKkxQIlCle1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D1BC54008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JvXBY015
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D1BC54008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHUxShgLFSE1gVHUxPwaX; Wed, 23 Dec 2026 23:58:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066680; bh=yZDhQCw/7lPLc1rdk6JdTDcNrnfjZ5fRMWZ2PLsEc18=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=JvXBY015hE+W5eZBQtSJNeJNOPKb6j+lg71ul42amdMpOae65m0aQKs9F1K6AkWHZ
 IVyYojgKLzyIhY52goWQ5ki35tMPQ0JbDo0BirxbcT8i8/OHeucNOmPPHdhfJQ3Wft
 5HgPHE1l5QeTggziKTt9HrzSDzYrCMOm1PC8Hee0q1BEOxX8bwBwch5dJJfKVxkDIs
 VYQdR+xtxURUr+lgDIjME/DjiiUsuRDV4NoKSIpPM9a+QskbWQHlusfL27k3Q+6oWn
 lpm7SwzeQpT0+iRP3EwZPGSoQ0kpsczye6Zb2D/RlPlvqNVrm8xnJufZliBZCOQBKZ
 0ttnNmcZdW4YQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <1e4c7f75641e9757325f5d6d4621a4302499991b.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <1e4c7f75641e9757325f5d6d4621a4302499991b.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806668088.962175.5661319177704450540@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDO01wogUe/Z042OJeAj6kAJPTNYAHIlRmv8e6ORhYZig+F729v2ZlYPKXRsINOTNH1e2Tf4MAMj3jNqbC/zR+ULZeXNWLpP16v4CDJhM1B7FC67zEmV
 Z9Dbokt4W3G/uumlpu6i7JJpJUUXORTyEn8W/9FD01Uweu03senLOtxyjwffpCXbdRUTRL3qiunZS0DsQlo1XW3sfrruJdOYIa+HxDJLLo1ntwhBZqC6nLym
 OqYSBMlJXzC0yxfUtEaL0dHzqZC9nRmOOF+VuUpwfb4=
Subject: Re: [Buildroot] [PATCH 25/29 v2] package/sdcc: add option for the
 mcs51 (aka 8051) port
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +	select BR2_PACKAGE_HOST_SDCC_MCS51 if !BR2_PACKAGE_HOST_SDCC_HAS_PORT

I checked the generated options with fx2lafw and with just the Z80 port
enabled. The former enabled the MCS51 port. The latter selected
HOST_SDCC_HAS_PORT and passed --disable-mcs51-port, so the fallback does
not force both ports.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
