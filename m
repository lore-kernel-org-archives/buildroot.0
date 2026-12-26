Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88342606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FoSavgF2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mKpQSp2D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6306380F26;
	Sat, 26 Dec 2026 14:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s2KQni7H1IfK; Sat, 26 Dec 2026 14:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7FF8F80EE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293902;
	b=c5RRryDheCkk4Zvz4KGzeg/UQ91j2SQLAyj/Mk3dc3aO43izoE6VJLgvyKDTcuUjGpkq
	 lP4lMkZUbUB6sN3QwiFLFjWJyy69+VQVdB97IJvvDrxRQQy/48i604RR6oVROnwLJ3sfD
	 xBm/G6eFapjmBUIW4U12TWqCKVN7fBbBBS/jJtVqR6DSOKzfFioSE8KwA4EcOfaN4V5NC
	 tjt46VX3gTO0KGTqCH4HNDH8pLQ4WyQyk8wwyeSIM6AFwjlD38XRG+SwVBDSx7efEplSt
	 00VpjG4rOXQd11YD37qEVquUArWPx5ot0bFqF9nGfDPSP8yydMBPuaBup9GGiUNUNOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293902;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=njzbBcxOVgWPqpKtHftK7xGbyER2vtFecOI9l/uqeG4=;
	b=Qf/QuH7cXi1JVAYYTDgcN8Kh6U4DGb+Zff7YHdh7UnjdE65JDLfYQoQGebcJtb6IPU6C
	 Bh58NxzDqAYO+FOCulLfqPIzIiSVY49QLSw96Bo8IdPPK0HLjihTxDNUvZ6x5LU8v00r+
	 +vdaZb3vHgq6xSwGPz+ntgSPkFCTBP27ahmDiq9RHH4gMQKHxnlBNY0v+5vpPDhOL85hL
	 SWAGdlYb++OqQhy52e8UAU6rcv5MFB2RRo/gLFad3MLrBIBqO6wkGzQveOimIGHYzeHTr
	 ZserkH7fHpWZk0oOvLEOyiVKrD7RrGpJhtB4Q3l1NEk06NafU/UdePPFbsquj44dZfQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293902;
	bh=njzbBcxOVgWPqpKtHftK7xGbyER2vtFecOI9l/uqeG4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FoSavgF2kA4nvWal/IRKlYJdK1vwgw+Pam3oTRUVLVq1xMyEQfgZSA/1636dSFUFM
	 3kAKLOJO0tYltJ0MKu42vJ+lHCbmOD11CosLLKct+53ib0VlAQ+JfrTfo6WkzmFSmU
	 wjICUnfKdZHju4geCwSRT4OL7R6aBoTJZCNO7EKQzOk7IUBHczNHO29cld/CnD2NiB
	 zrLl0X3iUD5/xb1Ej741fAuwV7eIN6xZXY4f3PKQD8shHfo+KcuXUjp07UAmgpdLTP
	 3oLcX7mTm0OiMsc0RQj9JzaV/3VW7E3R/JOaJWUYZG1Ee0nFVM9uX4hIiyER8P0gbc
	 0A/jcOj0SDmIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7FF8F80EE7;
	Sat, 26 Dec 2026 14:05:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FCE3D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 85AAA406B2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c944CGa1nAAw for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9036640712
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mKpQSp2D
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9036640712
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOCx7W0Oct6mhSOFxIJCw; Sat, 26 Dec 2026 15:04:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293895; bh=720jLjJyL8Pmd/O880+xU0u89GYJCTQy5emB1LB5rag=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mKpQSp2DLyFYYEEBZi337/SIdpO+3y7JLz7Wo67Lk0WSs46VaxStcPsTjN+A6OhVY
 9xMrffR1WkbwV7hCOQdLuy1pyDVj+0l6n6cCAw0BVzW29/s4wG2h8+TAGqnKm7MO3N
 Ff3fW5Nu8u0CXRtRKRJpMXes2N89i9us4d53ARm95f2Dc11N+OOYDwrCm/Ms47zw0f
 xs3zYd1clKGgAsPtwTzIfOalWFkpHZxkojauwAGsekTGhEyJ/IPsHU9AsCcq3PRWVE
 LzL2YJ7i1x3EGoo649JPGDCvmqHSAdqtZhpmZO8QVb2ltTkG7AewhZnvHozTTtbIn0
 eWNTariMXyecA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-5-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-5-angelo.compagnucci@gmail.com>
Message-ID: <179829389543.2885404.1718940976645624394@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEhMK8+SJvHG+VXJr8B0kdKBx6bMCBWxD30VwGnp8gjxLi7MRcFWQBbph3KOsDeg8TO/BYju40O2I8+sWKjvZFaMXwqRWRFHDDOCFBVj3RET3vjRYVGp
 PVcqMhhPKtGT0MR8LxQgx6R0wFVqKioiSrWHJZLAwcLy8FerleXmx+2BeBGty3GMNXb2BagjoLi4ZR6WfoSNH4kouX0caDQ093lZtjn//9uvRO0eKIIuRge8
 yTMPYrDTvn2i/RoTlzjh+dehWl/Ho7ewDzAgdJJ1VXx871lCBtgoDBfnTg2VleIM
Subject: Re: [Buildroot] [PATCH v4 04/15] package/andes-spi-burn: fix the
 license files variable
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +ANDES_SPI_BURN_LICENSE_FILES = LICENSE

I built host-andes-spi-burn and ran host-andes-spi-burn-legal-info.
The LICENSE file passed the new SHA-256 check, was copied into
host-licenses and appears in host-manifest.csv next to Apache-2.0.

On unpatched master the same manifest entry had an empty license
file field. The new hash matches the file in the pinned source.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
