Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB769606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FseFpFqR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=muL8s2vi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92B924062A;
	Sat, 26 Dec 2026 15:45:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J361XTF8QjF9; Sat, 26 Dec 2026 15:45:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D27D040619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299911;
	b=hCBJezXKhPaHuVtucWROtVhesBoMCB8ZTGZz5ad3H2RSj303HgwNO8s3VYXi7tsqGIyP
	 UPJ/eO26XRkXuC+dqp7dEOTuKisf6WT/qOn3a8ppj8UwL6rG9v0sQ2xI8TICCPV6r7WzQ
	 PjT6tomKi7CdyvXmjIsE5HA8mvnelFwBO+YxjD98hMi8EV61Zv2RCg8U5pUqY6qMEhG20
	 IxrKZXD/rHmfzf1g6MAJ89VvBWVfop06vCW75k9UelNnGzLw/JT3g4LFRE+eSshzyvMmZ
	 8grFkZSqHKlaR6t+75xcW3AjJsKdhtPo2l5ET0Y5CoOGFy8dcfyQHLKM2A86n9zYMmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=K6vqSUKjod1Z9zIRHK484xUcBpR9HJCZzNcWZJ2gDaY=;
	b=X+r3Me6BgY/M+lOqvzUfQeRpT6Ps6TsEdB1zqkVSTK1dk1XakKW2ky4S3qFuSOk229k7
	 CKHFBwhEJXKlTBIbKapl3Th9az+9A7PIiMq/kFmp1AlG4X7jvV3v6Ie7iwL5mnZogPQMe
	 nHjwxc0nvjceFgxzc/1CQeJ4pAPwk92VSSZn5KOygX9Ymt1GYRLRhbKnMvxV27p7tAhBJ
	 beznWdw4HNFzlkaq/TOhbnba1pqcF8CHZsriiLZqvi+e/bkCFpB+3ZOvoiutnPDS993HC
	 5nweP0DHGcBdtXLb1XRgFMEqflw/hj0WpM9yoM44e5RBWzk8/HDNXfbkU7nWmSRUwUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299911;
	bh=K6vqSUKjod1Z9zIRHK484xUcBpR9HJCZzNcWZJ2gDaY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FseFpFqR40+ZWI8PfR6VSEdvP2T0WBQgs1WysaDmXcjzkGYxX6qSdCkAcMK68dXaF
	 ZvdPeZLpMawWS1Ap3QYsyswa5rx/SIHezbx8dRlYuVgMUBTKJcdWwDKktGWJXXLPOl
	 YT3BN8wtr2NqILnryhqUHCVSQlxIO1KEZyrbDrRs5tRTMTDlPIrghfJzwKfvVrglA9
	 8bnHT6a3/7YkSJi8GcX3j14XCz49V5B5SVLPBWmoM7X87qFcEwJ5HJA0AtOLxi2cRU
	 z/wnLfOGzwldQz2a6iUsvtMi9chvsjTuDDIptl1l0AP/Hbb+KsIfk6elooBdxEuazi
	 PvVMF9a02zc2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D27D040619;
	Sat, 26 Dec 2026 15:45:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DF8B22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 002A6605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8b_AKyIO8kFX for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2438E6060D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=muL8s2vi
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2438E6060D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxCx8CkUct6mhTxDxIZpw; Sat, 26 Dec 2026 16:45:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299907; bh=KIhThOIwkxZkJt5DjMonPnmWFvoZO0uuF2WjrFIBL0M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=muL8s2vi9/elNqEL6gamgPamYKSdHsrhlmkOqs079QsRLbTAKxIgUDpZBnzZ+t4Ug
 1zeNaoJLSuUPxpTzq3Frv3vEH+8xYiR50/tvt5nsKnmABsLAYriK90moHWjgJjGM9P
 YYM6fkLM1uQ6G4BHkx2MdFlmJat1O0jmorO36cDiOjd3otBKKrGbzr5EgYcHvzcbN0
 sTjRM1kHfeWYjOeCcljBn9k0RpOrNu/U6t2RzLqRckui16R4WlbLKlLXn+9i3B6gD/
 wAk+n7UX4mvARtpCCBJyNXyNqf6aJMOSLH8Qz2wZesSbIgIhLzhpM2SDomNxzqmS0c
 yNbUo90f4xU/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: tomas.mudrunka@gmail.com
Cc: buildroot@buildroot.org, aperez@igalia.com, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113145201.2357363-3-tomas.mudrunka@gmail.com>
References: <20260324130037.1411867-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-3-tomas.mudrunka@gmail.com>
Date: Sat, 26 Dec 2026 16:45:07 +0100
Message-ID: <179829990773.3125045.17683284683079989084@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO8PT7Cykx+5BoojE8+DFtLblJIy5nQMnRkf2Lxfc80TtGuGzdzLZT4zXJmDI2NlCHZkgjLjnm0tUg25ZQs3m6LbTb2qLc4NvovkgLKTmX6IgyqoWuD7
 u5yE+fMdVLxc57szBH7wuf90w7BY9AKegphJZFF350l+2GSK9mOBTxbQHUXGzob8BwdJE3Rr/3FFoUBApmrja5xDRlrTPr5QvPtnEbN0uvGpOLykSLGiyQOV
 C7KtDeWpKGkJQxZvjv0QBLgRcBM0H0CagHbh9OSWv1AqPNT+MBiQzMo5Hq+3gujuOlf+CvUw2KFsV8TWCQAAnmZcJRhAEt3GslQqY2C/nPbGPRSCMa189O15
 9zIDLNNc
Subject: Re: [Buildroot] [PATCH v2 2/5] package/hidapi: depend on udev
 instead of libgudev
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

Hi Tomas,

> +HIDAPI_DEPENDENCIES = libusb udev

I found the direct libgudev user in libmanette as well. With the full
series I can build libhidapi-libusb without a udev provider. I'd keep
the libmanette change ahead of this one so the intermediate tree still
selects libgudev.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
