Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F36606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hT36leFT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YyhAkBTd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8321380DB1;
	Sat, 26 Dec 2026 15:46:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NjPojflwnicJ; Sat, 26 Dec 2026 15:46:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CC6FB80D0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299987;
	b=R0DxI6pE7A2nhN+KGHcY9Kl5sUcY3qGWkZfVSU36STtCts0dRaEyibdtFfcADK7BruRp
	 i9rF0TnJ9CgUDhRjlbB02bSt5SeyxXycQKssvUV46xyU1rdwPTtpzj8Ydn0AkNobODlqL
	 rsPSlWZHktGupdq/ZNMPn1DgfdJq43A0+GzPHpZC9ZIu/yQe5q3A7ziZwoDfY1HZYyVy5
	 Q8PHcUFBK/iZLCrzpOCa5JkwkKciqeIw18og7uqofIhbLDXBVpP2u7IRvZ0digmpgfhXq
	 EUH8hs+kTBER86DH3abmpKK62cs9EahOKAYLGw6YV6m8rbAPHIYmQzQFg9YavXctjQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2nH2Ikx6zsqy8FGtHovi3EHegneP0ow5GO17njmEvKg=;
	b=Qj+1sYj5VTM0m61lO4a8Nm+TU9NjZ0C8GpvC/b/25UsBNk65dDP8hdw5V4C5sCh241P4
	 +beGRGPUtZ8x8yF3nREaDqRi0OeEeH88YPLS7Z6qUi/5YnTbWPiKQ5UP72Tme9xjut8jA
	 EVOaWbGRkpg9iXIPJXM8LMB//rIoIVYzUmFc1TjsHmnMJBkVg6jcuFLevV7bSDr//IMA+
	 KN8mUnUrwD6gvtcYavpAvGzGIzAY65uL5UXsVNHkiahEUDaXvWGOmkUSwl9nL7/OaknGp
	 lBVBLviqPBI1e5RUeynxD/+mpvY0hoMCrxlG1v5XZJOKmlvA8Gn4PINMK1j9gLUCfHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299987;
	bh=2nH2Ikx6zsqy8FGtHovi3EHegneP0ow5GO17njmEvKg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hT36leFTNyXhGLeqks9fhcy9c3YgZzvhOpriFs8uZyntjbVkZftpyqxHZF8mALyug
	 8tnZODFtGqmLfU1iSNgfmbablONUwuU9J+TtsSPQtqLsIbsbtVgee8/pNe8vo0uDFF
	 VPbjuXsQmjCT4dhTXNKEcCTeHEGWXN0XYiRBmMWggF3/lY1pGkGcNTNnXWCzAGQJBb
	 2q8pKrOgDKF1sOdgbdloMh+OGYZxjR5qbKCxU8hGKwciNv81muQZ7rjVq5SG2+7ZXJ
	 4kty+Z9JDxnjNbSKnqR/v26al+Yo69biZNiGE2TUWtpB62wrY8/cb0HE+AjTwVYrzp
	 tuCgNjaO/RThQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC6FB80D0B;
	Sat, 26 Dec 2026 15:46:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DA1575
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4B493406A7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ezv-nt5Uga4p for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0E05D4057E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YyhAkBTd
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0E05D4057E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyLx8DBkct6mhTyOxIa2H; Sat, 26 Dec 2026 16:46:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299980; bh=rzn5YuJ962VxC5t8pE6Bu5jpM038B5WFSnphR1U651M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YyhAkBTdMOjGMgLiTurPGexZej3hQp7KlOtRDiyR/KibXA0XeT8gKpOzaGAOEekkB
 vnYInhnCNWcGYQwPqVRr09UnavHXdMmVwa4SkBEbt33NTBpZFAqK45CuRrsIn7iGRA
 IXXflSR8a/pS8cBzeITDwRyM7QW4unU4vn/XWXMLB/w0oZBLcqEgyyvUUlpKa6i1Iv
 /FKkuJBnpTRqgpKKpMEyYJ4Ja4WD0awO8zlAojvWdjDIPAxTwLCBs+OUDDGOHBhh28
 otsfpyWTldvmJGntf7YoCkHPODVxd/sUS+2ISnshrDpNOG6clTOuR8zEiG57uQlehQ
 x00OAZXJgp2rw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, romain.naour@gmail.com
In-Reply-To: <20261118114406.3000754-2-yegorslists@googlemail.com>
References: <20261118114406.3000754-1-yegorslists@googlemail.com>
 <20261118114406.3000754-2-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:46:20 +0100
Message-ID: <179829998005.3125045.759987240885967321@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNqkbTyrW8+DgoGorHEFMWrVpfLT6c6OQ5JKqUoxygZOkIwjwPKMaoleU1W/BLbxaqvC/RF0yVNKN600M0EMDTfdYSkaOWTqEfdxgo7BG9/ifmFfFYu/
 wOEcrSj6GXY//W7tapSfKyaK+OUGO8xOco9xqAsjD49Zc8EtuwO/R6D+6bSXZHsRmPHb3a76GLEg1tAHf+hpFTgRubGYYK/6Zfr2Me3hkdCGqklol0XvxIxz
 DtGB+oTsUuV5tk51Kq3LbxQNK2JqYNUGUYoDU0ufD0ITpNeMyk0jCTYxhyD9F2XgbtIMhwQjR7JTBodor2ETFg==
Subject: Re: [Buildroot] [PATCH 2/2] linux: switch the xenomai extension to
 Dovetail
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

Hi Yegor,

> +XENOMAI_DOVETAIL_OPTS = --dovetail=$(XENOMAI_DOVETAIL_PATCH_PATH)

I checked prepare-kernel.sh in 3.2.5. It still accepts both --adeos and
--dovetail. Do we want to retire I-pipe for users of the default version
before moving to 3.3? I tried the old patch path with the legacy entry
moved under 2027.02 and it did trigger BR2_LEGACY.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
