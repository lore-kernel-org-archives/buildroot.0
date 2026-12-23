Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B49606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VYXAaVMe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jPGTDBd9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2684D40CB1;
	Wed, 23 Dec 2026 23:00:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JbyD24zIdSPe; Wed, 23 Dec 2026 23:00:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2EB5940CB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066798;
	b=laRkpYeQnYlscgI/r+DiaT+O27drxgGs2rO6FKWft7zbbwVejzZ6VxLBppSVKZ0oihJG
	 y8D5YZbf+hJCoT9SkwciXNSI1xYu8BFvIQHT5flaJzFB6kGLwxk8UERQ1xeWU9Jf0ej5J
	 NibFBVwmjkSHj2aMxmLvN/DuUOgsdlpZRJCz1ylQKmpNwxZmX1J5YPRHBdaWXBcCUkP8/
	 oOGwmsViuFBL5zwcf94XgNv6ljP8mMlf+MBfDm2oIV5qQ12n5QpMORHtWwZseq6s4Y4R3
	 sNtgx2Gw7ksWr6pBn5DKH9q7rodATa/3woW4hoV0Gmz8iSWB+UmotUzHUI5abm+elzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066798;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=gJ3Q3c6WHutl2z4ga6XDy/JVGZh/kei5KZt9KRcKCsw=;
	b=nuftfPW1t59WLp/CQvSsI7fIRBUWn+B32ALT26dYta+Qrv2vQABOQxO5OV3bQtLdgENb
	 y3UDL5LBHMiqwyTl4A657kfvN/zKGm0aYEcOqWUIOvINRBJxq/szhlwe0SZCuwj20GTn0
	 q+LMlRzFXnRCd4H9PKcISMNhgrkXcHeI0XYuln52GmeSdfkIF11HEUSeFIXDktV4HYn+L
	 mygPlUgAg23E0pBp3e3ZAAKKVEe57ztBy65uS8Fx/cyyfDn8Y2ShDuuHCRa98Qiqe4STN
	 LuwfHRvpbwVVsWQzjadeE1L2ubtYWveIrjBAe/WrgzJj30PE/cSAMu18tYGpkxTUdVQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066798;
	bh=gJ3Q3c6WHutl2z4ga6XDy/JVGZh/kei5KZt9KRcKCsw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VYXAaVMeU+qcSxmL2pBAIfQDCD+edrIVaG97Qi/2al8B7X6cLKNhi1QRKb1oBiVMg
	 ahpa0Kyihie/FHA/wFXGDFlSLbPF0tnCYFXVutrozPkmVw1aqU7WgTLYDrqIgJu4uU
	 TPwpsyS7YK6EwFO6Sl6ctOEkjqHibHllnSvc8u9VsNmJAzxGDuup+qKiRDqO6xSJse
	 etYISH4Yse70u7SuIk/XqKXZ1A8rLbtHxwMwpHT1yvXz4RMVUAnyprGpnrlhu7fZ3c
	 u6ifQH/uathnPIDl6m2GOZZo+DiOPTOyYsOwrZEm15zH8vSciEZeiAQyKkFpUETwUK
	 bF3LqjWs7PD8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EB5940CB8;
	Wed, 23 Dec 2026 22:59:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62FC56C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4943B606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Sz-tAbfiPhs for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 661E3606F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jPGTDBd9
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 661E3606F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:52 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJExSiDFFSE1gVJGxPwtN; Wed, 23 Dec 2026 23:59:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066790; bh=ecpqV8hDGDrRMRPRgHBtTSQE7SWExPSOUIsDn1jElws=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jPGTDBd983vQImMEusgCP4ww1rPvqAnGmN18b6+BVvgH7XOTugOotNwZEcrtf//PO
 a71ik+eMMxClIKnHoWiUQLAVdY/vUGyLFfSZfmrq8eUHeebIupRPDuZdbRj9z+cgGF
 i3+cUbHDyq7/+ce9CTUC/T9l8CdMiPHExS+7PVwqf9cUz0vpJUn1/zJ2CJ+ZbQrjZz
 BokvBt5MVW7qgcf62QzuIJMirdE8Q3ANj23xc+d8jdLFoV1sSDdyssdnn3sKEv9ydQ
 QjTHptCuR2Wcd8nI9UunIo4ITncvHACTYzw0TYuIr3VdrMFMOip+Zq07hpzUeAEf4l
 FLRSc9AbF6Spw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Edgar Bonet <bonet@grenoble.cnrs.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <2ef0c48c-354b-4109-a137-1c6bd2c3da43@grenoble.cnrs.fr>
References: <af8e78be-f4ad-4543-a166-b2527c0e9c3a@grenoble.cnrs.fr>
 <2ef0c48c-354b-4109-a137-1c6bd2c3da43@grenoble.cnrs.fr>
Message-ID: <179806679032.962175.13647052453519000492@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE37pURbt/xjVyQnH3G+3OnW74tqNcV2tF4gaxoFBLGGGB3/aq+8g8hxbQ/9Ij24x2syon4HU6BBe/DoUvqVzshtuSRcPYMJZTM+Zn/klmd36KUfoTXJ
 NEUTI1th9WUEYqKT/E8NT79Dr/wXQcfLg5xAoSeqrOJ67hn/rgSXOB20ZSaBfevb6vKcwO3vZs1gg6j76C9wIFDCQFpq5vxgZtD5HbJoZw8cwYNUTYQzzn0c
 e/+t48ByLjyEfO6PkWpi+01NQkVCmeNHC6nf3p9NEGo=
Subject: Re: [Buildroot] [PATCH v2 2/4] support/kconfig/patches: add missing
 patch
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

Hi Edgar,

> +24-fix--Wformat-warnings.patch

The missing patch is useful for replaying the Kconfig changes. Please
also record the subsequent util.c change from 1f5095c1d3. After
324612d68e09 the second buffer was PATH_MAX+1, but master now uses
PATH_MAX+20. Replaying only this hunk would leave the imported source
out of sync.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
