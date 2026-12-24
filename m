Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63910606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ENqcni06;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SNFA1TI5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35BC160B0C;
	Thu, 24 Dec 2026 07:42:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WO_j6zUM0VcM; Thu, 24 Dec 2026 07:42:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5BF3D60BBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098133;
	b=AGBPdlozcv5w8wBNCKpUAFvf+bco5/G5LAN92tHfhDGtB5laGYk2eUAEpYIQhjPgohoG
	 HFgREiT7J77vTpCoT2+L4GmLMjdKV693SoyItuSwbu0K9MCeUrn6viLPtZ/K/M/C/E1p+
	 HstVTbYSbquVgXWAhKK47PMyzInx2tw7UgtnmINveFXjfSU4R+z7/ireHpgo/g/USMf9Y
	 UkIiQmCh8EHM4e9OSgSkljAru5yOYbPuex4BOygoTH3ohQqSNWJ/ZbKv+iPt9hthfYBkU
	 AJ1Pb9KGd1mZ6tnDyrVr+LeaOOjXxAf9lC91lnj6WWK000F9ODTozw2RaJTcgaCjUnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098133;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=N+wpigk0EmRKThVs8EW01dw7vRJQn/jfcjWXWAKxTzo=;
	b=M/YgAUHJ4XUzCNpNBxFvgOJ+k8Av3Qj3U7Ny0ASqk381H3F5QxGpmskh1iRlL44ysNl3
	 C7k/TmkE/s3efp1ZZQQep0NoUlocJKzErrP7Wa3iKd7/QcW6Um2KwWnBJM1rQYQeI1JVW
	 sapxxMpk0CM+93/OZfVdLAkJZwXFiq64FVU3ABsADhq+bIhOLIkhaDUzEDEfBgDd20wZ+
	 i39df/fPylCqCwmuta08SMLQifl2nwf46mLiVvuBwAF9YtECygjoE7f/1c9ePN0rFtrkw
	 5FWa4RCjGFbB4OWMpqpvi1Y+7vJntljcSs7ZYFl0VYP9F9p8ETwKWkCeYqv1BDgPjYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098133;
	bh=N+wpigk0EmRKThVs8EW01dw7vRJQn/jfcjWXWAKxTzo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ENqcni06nGAa7k8D1PU1HIXBq4IJlIpAW1HDfdBOBoPgyly6XT8uzGdknrzkWV+bv
	 oEB+XuEOYH2LSjwhT8skOQipH+jEbrRhzCMQIl0w7/PlSifNKAoLt1m62h8zuUfXrM
	 JBEK+b7MNvYy4ojTYXhxhErFiikXb75CMS+YqaZcaizM9/JOErgxFTPoxksVjybg8w
	 gJlbmSKgA9zpW+zTGR/U7uu6LLPHXM7Qq4B8nEnwb5ZWvMmPeiP8wkwlUBxOfvHKF6
	 NvhOl5V/ywEeGBRDdE9GE/Y9o1VUvkmK9unCLXoeJ7UimynS9G4xD07Y2XwviFNSqd
	 5NQLK5w1HEjbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BF3D60BBC;
	Thu, 24 Dec 2026 07:42:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8916BD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7AE04809C2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VbV3fDIy5jJZ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A510A809BD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SNFA1TI5
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A510A809BD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:06 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdScxJ1x3iOfWgdSex6jTm; Thu, 24 Dec 2026 08:42:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098124; bh=uUtrmdVWPSvD+dsJR95428awZWUA0CIJb9NENUpR8sA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SNFA1TI5cKJIZEp4ByG0b/nUW7JYmTnp6+8q+EXu7bLJVrxv8hrdgTL+JdLh+DuF+
 MtnShEFZUGC82XWT9OEAzs2C7g3zZkKhvkK4ttu3K/DAsZpwhWdO4fG5jIpg9h9dhK
 IUvceLSlNpZB7YsVMvcadNqCXg87SeNQxhHZqNhcQOiXyDhh25TjcJkzqAlYI/H5Kp
 jgohY48JpKv88ICBmLOC8Yp2NCvcIbsUlNC+yvqr2mqEQUm7u/cBcr++OiODCPcY3d
 lXd+YfT1M1LxBecQhKC+tsXv95VloGzVDAZzMdFDHYvZnfMTlGlhbWfg8z5gJoLDU9
 4dDtNfLculyYg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Sergey Romanov <svromanov@salutedevices.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20231117094429.30820-3-svromanov@salutedevices.com>
References: <20230825233328.35c4a920@windsurf>
 <20231117094429.30820-1-svromanov@salutedevices.com>
 <20231117094429.30820-3-svromanov@salutedevices.com>
Message-ID: <179809812420.598798.2868010284371302152@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfI7zcbyAGeiYlfeblj7x9sUu03H1SwYcpxrwiHJAguqQg/JN+OZ4Nhhfp5jDA3Wz72aCCZWXnXLKH8jWoRMbuvmpvoHmWn5COrCEQ6iZHahut3XdZvdO
 qZ2YMxCctp5O0QE0q+exxnvE+CZl2Utu9ki7cqWhVQXuy7ra0kE03uYJzIAukHv9604NvG1hSZCrvW/HJKzt5YXS5UYRIioHsaagd2det68Nvond4uAOO+qe
 dUqXIbfamk8Sa+Ct12qJhKf7c8YY7m6eTsgNcQrU5FA5dSPQuKS1tDg4zcizYDhw
Subject: Re: [Buildroot] [RFC PATCH v2 2/2] package/sysbench: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

> +	select BR2_PACKAGE_PKGCONF
> +	select BR2_PACKAGE_LIBTOOL

What requires pkgconf and libtool on the target? The recipe already uses
host-pkgconf and autoreconf. Please drop these target selections unless
there is a runtime use.

I built sysbench 1.0.20 with CK and LuaJIT for x86-64 glibc. With the
target loader and target libraries, sysbench cpu --threads=1 --events=5
--time=0 run completed all five events. I did not test the MySQL
backend.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
