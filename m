Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69737606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=shCVZ8Rc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DT82fOtE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4412F60616;
	Sat, 26 Dec 2026 15:44:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PfMhQc4Ml67k; Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70A9A60607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299886;
	b=lJdWY02EYKHwP+9v/mz4sJ8zUFy4nfofDYBuLXusUI/k4CqOfksq7NIMXFCizWoQwIOn
	 3b374Gt1NqY/JrcYAoDc383Aer+g9B3rT1xCYHaZ1YzeJOcW8l0MGReBWfDdMZfvRuou4
	 IIJ3oCHLKJYCc69WXsv4AJudKQqLk1yLoBKBGLXAA8oAs7VNKQCnaC60mBDa6QAdTHlhP
	 7pu+TWrbmRg+0A9vh7j4Mrt/97L0KXZFS+D5LJv+Kyind8Zb54Z/Z+fnSnrp2VZcjD5eY
	 XQa50ByXo3yFeNMxV8i+VgiP1/EWuyHeXN3DUHZ/2r8D2fBgzm3eOjoRQCrg16gDQQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299886;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vSVDQXFYIrJWBuefe6UyNr+OnoilvbZwMGVLABV304M=;
	b=d4vP0p89/Wfu1ZFP4PB2m2ZTbpB1IixfCR8YLlxID/0u+CUdvvdmn6XaCZQF/YG+a67B
	 JO6tDcFKVDA9Oruite0MxDhC+p3hw7mhYbkJUem17T2vVNcCGVS93uIxc/LLAS4C93hu6
	 IyStsbGX+nEQX9+yMhhqyAqk3VXhQhlSLcvzJRAoee6IJKkY03OD5NA/DqJOb4KdT6Wgu
	 rDSCOv0fNvyzE+NmoJHLPk8OFZmeJ9dW2AEmnWory3ofnQgImqSozXkQbARkMruMV4a83
	 tUL1xYPeay8C8PbJYwvgnOtl7UuT+DPAuDd9A8J+3ZDBUzGjxoY2cVvxv/19ZBlCadw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299886;
	bh=vSVDQXFYIrJWBuefe6UyNr+OnoilvbZwMGVLABV304M=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=shCVZ8RcOn20WFHrGNXkAS/LKvd1YOkwAVQTzVVz+8PbtLmPNgogYPrEeYpaBv+mQ
	 EO6KlqtxozBjCQzKFkOsZ7ekbrPRcTzwbF3t7lGbVkddq/ghi1VAqRFwXS+WpPlC+4
	 64l6epymGYyBiRgf9jGRv5GOFi0Fp1gr7NQfjb4sVe0K+EOUQEr/uL8ihJ7iz0XExa
	 yIaNG2X/glCU2+ohP4b0y+GieE6I2C5SbXLdCmSDt0x7kiNplztRCg5NZPY8QlhAVY
	 ePzxwDV4zmeB71+eIvKwN5BWtctVXjDXjSUuOJ5gkascBi1lTNkQmnJTYOZSGFU1Y8
	 G19mo5cdYo7vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70A9A60607;
	Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B632775
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9BA5D400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Evd_T8eQymIU for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BF09D40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=DT82fOtE
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BF09D40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwox8Cb7ct6mhTwpxIZl2; Sat, 26 Dec 2026 16:44:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299883; bh=+lKMw4DiCHDsTD2fjQzUiuqf+lrsUK7AaKlQ5d/jf2E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=DT82fOtERuST166kOB0qJ0UX/84Bu2EXhC1d3FNDVxRMqjNJ5Q3xVp+Y6RyKGfT/u
 NlbhCKtm39VA8WorlTRhOOGAofyc1qQbgZVR28lNcmFTIohEZtKYutH5NB8kVvVbmg
 ppsU8d9N3WbjTFUXudDGbpX/Hfrxfv4trTfm2lUgb4OoG/vXxX71c2ShQ3siezuOK9
 JIGXZeQfAXWZLw5EYs982czTMmy4uA6zVECVHpdswJE0VXVcxFx02ajgqrOOdkqMmj
 W49CRx/n/0P2Myf0mUX9qjEQbdRQ4wxCopFQG6jqfRn+lq2BiVWXo+3l+K3t/aoZol
 7Zfra29y6ADpg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: pieterjanca@gmail.com
Cc: buildroot@buildroot.org, bernd@kuhls.net, a.messiaen@televic.com,
 p.camerlynck@televic.com
In-Reply-To: <20261112150827.4113279-1-pieterjanca@gmail.com>
References: <20261112150827.4113279-1-pieterjanca@gmail.com>
Date: Sat, 26 Dec 2026 16:44:43 +0100
Message-ID: <179829988337.3125045.17514873091429740735@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPcM5M5Q3CU3pcptLqYcJmUx+mMSowsQ1fg1GCLlZPk4+tP5TZ94s5sMYgxx6o3IDVfjtW9BqfxGnLoxGm+chFDFt8B8pjri2WSO9/9c/R/miPdT9Kte
 Eug8/zDqLJqs8nxCqXznrSNm7p14OJSCdEK8wdCgfusQE2vVzMx565cWM+2lgoRLtxJrr6JQjfd5JQWLAyZ0QDrHYcY1xDOt3z9zGIljIj+dM5pyImIrzyfm
 FI4x0cBZssi4AXo8qs+p94vBAI6x1KsTyqDI074nkOrDo7qMqqj1HGsLpprZVpXB3K/9yn+4/ZgozydRbn0HF0Rt1cpI49qFtFHhrGpYY6U0z+M9KEd+lbtx
 ukCLEfvxd+wtBtDBz9OvVr6f3oI9zQ==
Subject: Re: [Buildroot] [PATCH] package/linux-firmware: add support for
 Intel 6E Bz architecture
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

Hi Pieterjan,

> +LINUX_FIRMWARE_FILES += intel/iwlwifi/iwlwifi-{so-a0,ty-a0,bz-b0}-gf-a0*.{ucode,pnvm}

I checked the glob against linux-firmware 20261124. It picks up the Bz
PNVM and six ucode files, including -100, and keeps the So and Ty
patterns. Which firmware did the AX211 actually load on your board?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
