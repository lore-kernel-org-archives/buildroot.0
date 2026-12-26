Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69370606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AgNEdqEa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TfELXeti
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36C5C60617;
	Sat, 26 Dec 2026 18:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9LAE72RQLmhL; Sat, 26 Dec 2026 18:02:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 117F260612
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798308139;
	b=gXOVktJ6iTJ9kdx5TMmDlMQhsSBX8gjqDPPtOlQgwmEOZ3EeK75LqcOLz4Q5o5x0gc8P
	 qCsjRD43Q+5UjGQmcnkvy5FHMySTCGu++Gnk/BQGelp0hnKSV1rmmUoBlJOEVAGomfy0C
	 BlnmA3Or/OhUh/8TE6leooj1JSFuMALwyQc5fleH5tgpICCb0iUNQ5cuUvA51xH1O/7rs
	 31CDThMgOPO0M6SfApFmlR47h96P3EalE+O0o7igqzl7n4hpmUO+pbfc/9mhYxDvoPgSS
	 KxGBgXSFma8BOJksZCBtMfh3ms4/Aumo0d2lcZ30fUbaV/JL77ZC+TWQSJAcXWcOJ1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=lKo5Q7NCOsxeLBbldleeDsXo9JtOMP3WR2FFWofHA04IEiHnPPlAHfR39jXBZo+qtvrg
	 DGB+e5uM0n4kVdl/uKOqPKuU4aLt/5F0ZRX26OBmggoleHLCzzSH9SUJSZz+sR2pbdvdj
	 7oQoFpXYNs1R++eZPQHIoXKuIB2wP3CzVheUeD00C+aewG2gjQF+i9QHV8OsWgedFBq9Y
	 8fgHnHTHPRV6oBLgHpmHUZKSmUKNknG1KRn1C1mJdymR/i5DuGXnjd4a8sDmRisflNNpS
	 ipSh3AtzMrUywVS9qsNGQFv8PNtEToWP8985uBA2qZBrre/mewZyOVxLy9I/gDufHTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798308139;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AgNEdqEawle8s73lT40wBtFcWmrYW9k7Ya/pkR3mUKwNgl5cMNgxX8reKsdDHU1rr
	 Gf+dMS1jmAoxGdYI8W139ZcMTw9z1xGRdoyiXFnEU7v7x8JoB94M5GkVj6HT64hfrm
	 PbyWGXwwJ341iyw6YricZ2LX/Zo5pZSevzRZD9F+WKpy/wg7qYsABdA4f2l7Mb3wmi
	 08YKS0Vi5JeT0SUSc5yjLyuLL06dyWSAm29SA9tDFBvT1Hfua6keCedHM6lhy/ksdW
	 6jHWJk7RsaYhapsGh7H9y19GAmBoZrT5d3UL4i+U3xm4Lza9mCVTSL174dwvBy9kRi
	 YzXmjP40Tan0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 117F260612;
	Sat, 26 Dec 2026 18:02:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3885A2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:02:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E76740082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aigHXVZ06X_a for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 116F64004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=TfELXeti
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 116F64004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:02:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hW5pxH9debYILhW5rxhhEW; Sat, 26 Dec 2026 19:02:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798308131; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=TfELXeti0CtHFMWZDVu2J3jNBkLm8BWRjPrwVRMuuQCwr0GZ+J965FYxGoDNI9dhK
 ODTL/3MHkSr41elpHVR098o1Bjr0JLWguQpKfhZZ7UqvIqV3YGMfj7drqlGLsbKEys
 daxaSnyYJzp4ZMMnMHDxJhTpVJBVjSa7sRgec6ZIoI6xQ3buBc6rZ9W7A3/UY5PhGY
 An8KuyONkHfCTAX6ChzhC5Ul8OiXkt9TP/ysNYx4h7NOcjk/cX8ZwWvWh+E40xvPSz
 i/R5my1dQ6IJEYRSdGRmPC/1TUz2/jIQ2Dn+jp8hDFwJFPQLbgUTcKdWpPLhhrsnoJ
 /FRP6s4ssj2Fg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, geomatsi@gmail.com, lkundrak@v3.sk, ju.o@free.fr, 
 kanakshilledar@gmail.com, jan.kraval@gmail.com, kanak.shilledar@axis.com, 
 dlemoal@kernel.org, michel.stempin@wanadoo.fr, jagan@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com, festevam@gmail.com, outtierbert@gmail.com
In-Reply-To: <20261226163840.397707-20-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
 <20261226163840.397707-20-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 19:02:11 +0100
Message-ID: <179830813108.3514949.10940129354688945526@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA0+KKu66oM2XFIPkOAdP9GsoFqPbrQPJavr+ILvblzS27HV6REkxCcs8UgrpqgkdJXEbsxB4JMDlvjcHc3IkjSYE/y1t+GHjQCmWwZjYcENhIFtM6QI
 Rjrq+7Cpdx0Tb+NhWpux5/57tgekbnIS+FByeen3iBAQKOEgF7LKOmQIRRJiFfh14raaAsePKHAQmbJDpKfFGUJp/wtEZ8s8fbCNZqU2U1f5KMvSsLKBTiic
 ymwWpTho6cXq9+b6sPTZCeTqWuyvgu9yhPX95GNghCeL2Bb65WSOWfxNS9B/+0C9tzsDuuZjGWDGvgt9EdW687xGBBQx2w64ROUmhD2oo/nlqt705JmuB3dU
 hfWVM70cZzwRnEeEXT04pU6UExgzGpDSNqBSehVNxJjy1RmmrK0xkaz5mi9fQ/zmHb9cy0On3lnAS6Q+1IZECJ0fx+9etLawU9k3ssMRghDRTnshK5uF01rP
 WPcBgtRQrvai1whOYm3BJPMUsAR/xYSOwg5t8bW6pxa0kjBaph/R9MtH+Fm683pMxlkaxiiSjeOjNQV0zEf1UNrboNvwUgqRme6YlACEtWts+xoWYVfEHG7o
 AY430mcgCLCmpP5QCBPy1BsGhMbB2+StwE7zGD3/idbXVQANb18XthDFU5U8mWDgLKfzpVjdMZ6KaZ5mya95mcOO
Subject: Re: [Buildroot] [PATCH 19/19] configs/linksprite_pcduino: document
 Wi-Fi setup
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,TVD_SPACE_RATIO
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
