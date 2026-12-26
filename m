Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85598606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e6BQNhQt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jjxs+5OR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 534EC40631;
	Sat, 26 Dec 2026 18:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SaO9v1_WMkcR; Sat, 26 Dec 2026 18:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7E06240572
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798308135;
	b=Uzol7zZ16T/N2pPCpx7cjaglak7z1ZWYSYrYuVGPe+MUNJSaPljCaU8WGp8l6NZ/qrR6
	 8bIY2vj27qiDxw/arvEH9f6vlEhZI3unM+fvWA/kCB6i7ot0Mh4YDWXKkSPo+RKzWTxaF
	 +Dk+B8PEuP0NAJsXpBU4AeUGT+uAxAFEL4/Mwlt5aM3yA7mkewKj/dWO3w/J5WMTWaNdH
	 bTSEJmR8cvsP4IES+ucRQTwj2ZUqJuFY/q4AUypy95eYU57nuImvC5SSpxMLUoNl6pWzg
	 BlvpdPc302AYyV0Bqgt1G4OUYiBQdT/YvgRhy63F3Zl8Bi1pXFtNOgx65faafZmLc8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=m7+dSpRNugwK5ko7ilCqc3PEKzYXkeMXmcely5dChofWEe5OPW4nnUa7rYEPato+8MZl
	 UPhvX3OW2RuKgoN0bUPYasx79YQHaRL6XEJ7KKkxwnCKykmGFlyimZjjHG7dHTcYOupYu
	 ghhIJmkCxMnXqfXZDAR/o22vIn6wnc0scKmaTutRFM24In/GCkeSPc7H1YPbbs2Fs7vqU
	 XjChPo/XNbFpe012OlzUIe3lK8B3Rjjgc89Gj6N+vJ2M93+rYDoDfMbQmYdYYmdelpa2v
	 KvbH5Y5kYoekjrJl6JXQ5pi1CwWOz/95GfLP10HxdiMkxmSqmYRwdnoVLvxoDJ4vgBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jjxs+5OR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798308135;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e6BQNhQtVBjaKBEmgjxvrCv54+egDjt1OPZNi8D7kN8BgH7qvjTa2/xDpAl5eGBTm
	 dD5wZC2aZ3666w+G1HAHYt7na0+l0qdR/d/7baFUsze+nm/IIMulxR1hViNPaPvn2C
	 Qc7WPRzpJlg5EO9nqgioPS1/TTxh5hk6smt9NOCq/3gpeQ0hYTvu0Q4YrM0eXVzfWA
	 Lh9CMt21D6A6DiQ4d/0iGT6y4iLrkWhIlHpSoeN7IHsobGaTxIRx9sUCl7tabRKtEp
	 FmABdGekV61oF01oGq1tHb7xEFA3bPrRlfDsCsl+Rs92T+SnSFbvv3mkpeu5WyZTZl
	 nDOfm3qqTN29g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E06240572;
	Sat, 26 Dec 2026 18:02:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 689752A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:02:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5A1DF40572
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id goALsIQllwX0 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:02:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 080DB4051D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=jjxs+5OR
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 080DB4051D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:02:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hW5pxH9debYILhW5qxhhED; Sat, 26 Dec 2026 19:02:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798308130; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jjxs+5ORk3jWCJp4wLdKeBP1ZrNbmJpHrfyk2JR7TZs+Igr/qiy9W91Uk3PYxLWRO
 WA55yk2IGL26FLcuhkKa3/3IgkS5ZE2vrdtX28pThM3maHBDHDoCGbq1QxIN5fGBUW
 piDFQQscmNCO+szYm9Yqxqk/9lzfyDsZ7ROtxyBzULKIUtEbcydfAvB7b35M7BG3Hz
 DKxXeqOMKWIsNJAY7St53qdXxHapfzR5uvRx7KiHL6SjEkh17vnHK2MWLH0OPf2dVZ
 tXWpc0TSHQeIx5gHE33aMgZ1cBPKo13Xh6rbfSwzJYDPaYIIvv3KvTT5VpPB5OGdx2
 eOeDfnIRPYf9w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, geomatsi@gmail.com, lkundrak@v3.sk, ju.o@free.fr, 
 kanakshilledar@gmail.com, jan.kraval@gmail.com, kanak.shilledar@axis.com, 
 dlemoal@kernel.org, michel.stempin@wanadoo.fr, jagan@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com, festevam@gmail.com, outtierbert@gmail.com
In-Reply-To: <20261226163840.397707-19-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
 <20261226163840.397707-19-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 19:02:10 +0100
Message-ID: <179830813015.3514949.4479068048212520034@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCK31pJpwN5q0YDTy3vRH/xOLpmOyY5p0I2BjZl1rru3UmJVOFZTbJzHIqgDT4oWoXHmh+4e3XnUl/9DR3z5Q8NR8y2cfDCRCqRm+fRKjFYwptqlkeC3
 mNUvq4mjm4DyFJTLbtV0nC8Q4Vz46UIV4oUVaAS+ZpDTIp3p3H/uCzOxqTZR5Jc2iFYKtF0T7HzkHIOnX9xs3nyhjNP4Prhefhpzzlz0/UiVY3rmggTErmyc
 Ld0GORGh9LlrlB9b1nB9x7NUQPl48m99A44AU4tIW2I52N6ySyZkvlsXJeb1vw+0Pr6k3mBEpXhVKWJPAInglleylWgq//FjG5rTzqx0x1Q0SDees1PngNvB
 HQbq2HBesWQiZwSwwTe7vA+3xurkeSNK0e+2SC+wPeeuoJyFcuQ+AXOA9rEf6P0ZsYU5A5WvBhOltzhepFyJHSWlx7gLH4UA6kvH/f3zCh0S0Xb1NZxZGAsa
 oS19CT7j4J3agm89H33QI7ekmLA5CA2JlyxPMxpMlocmlCh2FAgmXKfrMlDCOpnkL+dW5/nYYFsNRwbmh3gHLf9D6XYyfQTL94R5BQ8Xt8eikDhffSCWZLd/
 kVxGCsyhzoHxpEts8iVEbBjJ47hbB/R8I7IAQKC/EG2gkSev0NVaRM9EOWfZ5Yt8vSv5O/I2dCTrFulA43OustwB
Subject: Re: [Buildroot] [PATCH 18/19] configs/sipeed_licheepi_zero: remove
 the Wi-Fi packages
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

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
