Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14722606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=akuFZUfg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Il8cU9Q0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E002A40BBA;
	Thu, 24 Dec 2026 14:04:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gcY631FuY3Op; Thu, 24 Dec 2026 14:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 08BFF40B3E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121063;
	b=gvqHOdCWDszOBAFTn8fGO1D7ptF/LuAKFJszBU/vIYKmSK2QBakEVWFcs4CTSVwDiUmK
	 GGuCfNK29h/WQWWrSSasxAwiJURvP3fV9S/8flwFpk7WMR0OoHCTwP+WQ7JqAM+VdikjK
	 hrFcmmAcz0Ye3ghfnH0IOp5dNOcoQQbfFGzDP+gRa1dYeQQeOAIExaQd/JZdbKNJONpcW
	 iY0K1+eBBdB/y/YXI9/QPHjYHSCBRnaGH5NzRJQaM1Qhv9y9QhFjIFZKjEMIccek7h7zH
	 8NLDb3BXj4llUfWNqWvynGmmn0Lq2NxT0tjKXIqZYzhso/pH1S+uYdVBOSruYN3kduA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YQrzHBMgeVaehTKrfHcBsihh1qmh1bD06X2JwPvCIeA=;
	b=f/0fJPD2k51xYyyCk062JQRe/CQaHNeRW4ofeMrh0RbFkLR2xnE5a5rUNzrRuMN4D/Aj
	 CbbkbNWEXrTAAam9JCe5eWIKf/bMB1pXJbu+6wFDpPYaWeV2OtvTdwOeNklZyF5VFDqjR
	 cJjuAkow5mgFHm5nxcGTWFi6QmScyzlhW7gBT0MAobKKvVwsgIfNEyOLG/uiSd1vDO0pF
	 2XwztT4saFKDLS9nocmrYPK4L281WRqYzr8HG3gscbA1nYCL9zyEh34p+4vN6jO9mCNhM
	 QBIkRCi8P2D8Q0eHFp855FS8144vZI2H6jDgsRGvjeBBF425NLmrOwVO/aDzrspP8Qw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Il8cU9Q0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121063;
	bh=YQrzHBMgeVaehTKrfHcBsihh1qmh1bD06X2JwPvCIeA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=akuFZUfgnN/sZnmSv1DZFeJMbGioDnnJUJ76o13DvLbRSjSBjl79XC9AKpjGPzkyd
	 9F72n+1MCKtR3ZLvDGKDcDgjQR6iQ2tHyv3fuACAkHQIwv3zs8xSJyzZ9Shwi2T6X6
	 18GAPVQalPw2Dc5boc3MkeJHZnyBdZQSQ9ilWyWPjuVsuNAQcgmEeZAoo0Fs9DfGDx
	 d8fLEFJGQK1KV9O4ixwiYv2pgMpUrXD4ezD8OOtgT0x4lGzrVDBqSUyd+XEYXtb6xe
	 P3oDosiW4n21Q6E5YqP3I3S54h6rf22kHQNIYHRvXKxk3G0ZN8aP8x7rT3nQw+mJtJ
	 9FQ0IU4zSkmCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08BFF40B3E;
	Thu, 24 Dec 2026 14:04:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C755B75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C50A140A22
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wr-Mzk0RHBWh for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BDF0640689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Il8cU9Q0
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BDF0640689
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQSxOobdiOfWgjQTxA8Va; Thu, 24 Dec 2026 15:04:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121053; bh=V8I5TB6SCwBH471UsUmcOGmCq/DTlyptQmA91Z7Jznw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Il8cU9Q0k9HcFjHVAwbVlQlyy6zSV1rq7g4s6ZuOl+IbVEY2hM5Z3I56hXDW2MWt8
 qBzeN9WIOqI2weXzgCgIL/LMa0NJLpLG/lMdeyCyuInASYO2wYpaMU9Yxy7vRV4k5d
 jn/rdl8shmZhoE/XNY4ZR6w7h3k4XhkJT8H4QK4LlpfzWRXJwypPLCYvlBWdLupzmR
 fg2NXMH7gXirZ6uQ16TmdF0BLef0YYtjge65FdTn3mqIXLpO1PGT9Eb2NskQBaTivn
 WS5t3hfUyEy3rYBXRbALx5sdA6crLUAP4KfQXcWCiPQBNpkhVcBaDi4txGmMOZMfAj
 BscWVibKLIuPQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ~ysi-camerona <cameron.auser@yardi.com>
Cc: buildroot@buildroot.org
In-Reply-To: <173351900956.17386.4143656986869554215-0@git.sr.ht>
References: <173351900956.17386.4143656986869554215-0@git.sr.ht>
Message-ID: <179812105364.3799525.11849112753363431878@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGB9ewpP1F9CpKA9VWV0e25PqtzUHqz5RiXPaIP7L6heMKwi0Si9qYTjoFsH4XohqUtgSyTqo/DEWqOa/op7qCxWlCkAlWPYe62FRXt6Kk6/d0t20YGj
 Jyrwy7NbjnhDTWbhMxXD45elFfAQS/ydomFHa+3XRFBSUXIjgLp5ERyNjND3M5SYzmR2jk/jnvN9AH3R5gBW4vv/ZC3WfUwE5DPmapRF2a2vQ2C3+0D2PD4K
 CUQIGYPDlU6XR5W5ebVEpZuNaVocwbK+m97eS78rsJQ=
Subject: Re: [Buildroot] [PATCH buildroot] package/rpi-pinctrl: create
 package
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

Hi Cameron,

> +	select BR2_PACKAGE_LIBGPIOD2

This can be dropped when applying. The pinctrl subdirectory builds its
own gpiolib.c. I rebuilt with both libgpiod versions disabled on ARMv7
glibc.

> +RPI_PINCTRL_LICENSE_FILES = LICENSE

The binary built, but rpi-pinctrl-legal-info failed copying LICENSE. The
hash file already uses the spelling in the archive. I tested this
replacement and legal-info passed.

    RPI_PINCTRL_LICENSE_FILES = LICENCE

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
