Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC09E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LBbfuvkQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jgmcUUVy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD04F60B72;
	Wed, 23 Dec 2026 21:26:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NUxMzS-komgf; Wed, 23 Dec 2026 21:26:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 91C7660B35
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061209;
	b=iyGKdEabE7+MKtudaMsmYrP6k6olNIEYQrJthkMFUtuen1nJRAa3asrCfykZw5mUjDcG
	 Ut3IZmlAvllDyrZrDuy9HdmYG242a5SpM5dWjfclkQg5P7WKTWjHSwkkb982XeiPZwddq
	 46R+frGnM7r+P3Hi7Fyn3mR9QOn2EBgK/kHKCNh1XaBdQlSxp1An2E5jfL0CcL06rXhT2
	 0+bOSue7HxkayWZqHRg7r6EpMbYryMnsHBrZPz+5m9qcEIEhAkDexB9SnNJOdsfsY9fKs
	 xdcrQrvZwQD24uPTxpJT5UQu9poNb0rfPPdbTCmEUH9Kw6SblNqkGdtIatHaSuOgURA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=109bYuqsv0ijLAnhxlykOFVS1CAg25okCJ8ICyt4+cY=;
	b=Jthys99+3PThAx/4RotdjoVSW2eR9cpesIqeJrDf4wKT/semfKfGFnD8QC/d4nPRXbV7
	 JfbegVOhYO8z1m0DwIzR/3TTckQXGXUrCC0UxC7x6tkqo2dguHgLRv0IAM/uskK65/32l
	 43YXnjmj/DlGquhYvK/08hCSsb7UXjzUtK4+707+Hcn6UwXLTufwPKH8GE4uJ80TBRv4J
	 fCgGgBdAESlpYs0ei0NZA/hv2N5DEC7TUDkZ4/5iBXu2ttezof48ZRWyX2eKC26bwUMGc
	 0E7vtLKa0sSWem4IXRI5pKJLt6bPj+cnZ1fBumX5AR9m5YoKOkOrQDnU9mWHZsk47nA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061209;
	bh=109bYuqsv0ijLAnhxlykOFVS1CAg25okCJ8ICyt4+cY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LBbfuvkQvf15EiWpgvDKqnFj7hHMED69hvzIZGDC+qdLRO/lFALtY0Ym7Hvw1KC/k
	 KVqvPQi/X9BXqNw84ZWIIcAJUS7NkIA5rcUfu5w2AwdnXs7noDRnOFNgAiVd7suKGo
	 R6bEx034CxOuhGjaeOmfiYJxFwlY0Xg0rD3yagvqVoSV+9+zSKK1gajYQoKfXgGQy3
	 lEZYVdXlZfRcKG+1nsktMJLdQgkvExyVnYCxXCXpP3LKZ3MKOO5C6+8ETAPzYuacPZ
	 R+B2CJmne30uMcNzUDOYoJaDhaF3Zay/Z03W2rmYomL1r3cDtPHcej60btNiGzsSQ7
	 987EsvFyibPNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 91C7660B35;
	Wed, 23 Dec 2026 21:26:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A66FE2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 97E804011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 17b1xP_wLwbY for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9969E400E5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jgmcUUVy
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9969E400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTrAxSAksFSE1gTrBxPht5; Wed, 23 Dec 2026 22:26:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061205; bh=eFVU5gWjPWTfnOqwShG/9MjcWejR5F95W9N9cjVqRAc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jgmcUUVybSyMs+12w2GtDHhqLwhuEfiqg+fMQhWZjno8bYZ026etHr6OjJRnECjBQ
 VZ2OmOD7+v7ja1jHvCJgPW2CLFd2Bt69cFZgc48Z0skAho2SGbUfqZiZO27c/EzhuD
 b/7I8keHzrIcOLbb28wjZqQAd5zSb1rLEu4LLwj35djhUr2cEZeGqPnCzNGznZ1idi
 VS32cd/QDpQ9j9q+1gUm9N7JRK3YV5jqAM2xOXYcf0PMU9lO2TQ10HYXydqT+UvYCX
 rnWaHVFPmZfb+rB4uyJwF6MkUZBJ7lEToFKECKE+hVIO8c9hcGrICrk3nqcKxbBJGr
 wnpvLIMJYI9pw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexis =?utf-8?q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261023-netsnmp-enable-blumenthal-aes-v1-1-bb34083800a5@bootlin.com>
References: <20261023-netsnmp-enable-blumenthal-aes-v1-0-bb34083800a5@bootlin.com>
 <20261023-netsnmp-enable-blumenthal-aes-v1-1-bb34083800a5@bootlin.com>
Message-ID: <179806120523.1039469.9571227494560402892@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDod8wHAyy6Z3Bz4NqxBVHohBdflatH6PkuSozRLBO8bgZ/EswwpGYzAzEM5zgSVQecvgfL3Q/3TpiH39CgAJ7RRrMUJZFDb2SG55NlR3K58+A/vm97v
 atHBFKTErSGuHWSqgDZTKwTsOV9TA2DKv9tuiKx3DnK7QUMjmhmoeJ3Ri5JLbUkG1fZDTfU3V4JNz6LNpZkJklmLnR7O+YJttlnzK4i+XXORKslrlZrYXwla
 bEen/IojxK+liYQwxQeqMTUZAJFdr+B4bdk4MOET7no=
Subject: Re: [Buildroot] [PATCH 1/2] package/netsnmp: enable Blumenthal
 AES-192/AES-256 for SNMPv3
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

Hi Alexis,

> support is enabled, so gate it behing BR3_CONFIG_OPENSSL=y

Small typo in the commit log. The condition in netsnmp.mk is
BR2_PACKAGE_OPENSSL=y. Please also fix "behing".

> +	--enable-blumenthal-aes

I verified this option in the Net-SNMP 5.9.5.2 configure command during
the ARMv5 runtime test. The test passed, but the client exited with
status 1, so I would strengthen the assertion as discussed in 2/2.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
