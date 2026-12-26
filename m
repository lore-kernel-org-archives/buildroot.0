Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88C1606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KqBo4ZFi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n+9qpL4f
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 899584065D;
	Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AvdUY3lUNgAL; Sat, 26 Dec 2026 15:46:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2276940606
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300004;
	b=rmg8LPBXWU0PfKoU8G2h93fJBW8M/doaXYg+J1UBfXJn+72Vf3/4V44ElUkrsHbtInNd
	 XXOLGW4dx7maEgk89+6Sn/CNeeR9DlEjBeVrY3xBNwXeE3M2W3CHQiaDZMgPrJ32hfkG+
	 prDzpQ++AMLh5f5J07SZWIVFx7ZLA7pKB6FdMEDHF6lkRE3+NxxZm0nTBmGwywIdROZrc
	 Li1jedsgbESdVLLOo90i1GQFqqOs5v4GvinwQKh2HCRFmX5SYSA1VXBJ0j3u2OOIVALea
	 CEeVC+tQG0p4r2mLphy7RUmyD67VZiPvNlA/4wMpXNXPfkyI1G6M2lgDkZi80VAWGFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300004;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qc6ALbCIVw6TPtgFaH0RHWI/ieYY6AF3+tHzdc/Pkfs=;
	b=aBpObSXLFRvJhyutannVskciTXfPYIq/XSOebnF1wTDyUTGq1nwceeioW4UX77ZhjI9n
	 Gzv2j5yKKg4gXYZ/jWyizzOYvMeQ1lESzZifrFEnhd4xvH/M1qxyJCc484Sbd12DSS6iH
	 Kq6LrzRwNjUB2z1GA55d7HKMKgQ1b7yMSd4LdKoKGpsNz2drgki0Y6jKWNZYSllsdD0Sw
	 i4gbqJzy5oa8P3wG/oHARCIEBoT5aErA9UosXt4IVEIJh1pPJHV/C6qTieTD8JgfADDzw
	 gM2O4mlUPxIfWEwsXQZVWNs+lrolb108vCqYbccbXovaDQmW8KkjVO5zVASD/VlbmQQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n+9qpL4f;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300004;
	bh=qc6ALbCIVw6TPtgFaH0RHWI/ieYY6AF3+tHzdc/Pkfs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KqBo4ZFiYkFyTVuk9k5zEsIDpxTe3FAgJB6atUAbSPAhiET2/unw1F2cHZ/R06qfX
	 HQFkTsllvWx3Zzm7yUpB0hAcF7FFTV42dPlhfrGBozIVSDt+y1Z8rKWvCHM2DV2MpI
	 JoIOx6La7+MNKkYwCbcymAhf0Ix9O3TVKU/03T9rdkVrIniOQc1oUDTqdSvSkbpFef
	 moKl3RbG2EpX9MYVyBnKE+APpoGO/EpwVDUtnDmVAj3ZcS4dFv5KAGJG21ADQHd/oP
	 5ya8cWHpTi3pIKow91xi4OykpFWj17xCSb0Rll4dKfMB5+yVevbRXUCTrImARpCMt4
	 fRBTkTiItzipQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2276940606;
	Sat, 26 Dec 2026 15:46:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 40DF522B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3305A4057E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PY1RYnE_Veiu for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2696F40606
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=n+9qpL4f
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2696F40606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyix8DJlct6mhTyjxIa5f; Sat, 26 Dec 2026 16:46:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300001; bh=0rjjp0MlNqFT699PKhnH0YK+8Ev/XQj4t0RzQMhw2FA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=n+9qpL4fWWrrsZaGAuoEdaXx2HrxI7b8WO03h6W85Qieyfh71H4fVmKB/kBbjThoG
 ZyuinPTRwX+LTLON4NQKjSc+RWLAix7U+T8pvJMEmP5MQBv/EmdfseD9wOyt1uZwyY
 DPWBtVw0iTDK1uq19Q4VYnjGi+2/qe+hZZMQ2yJBUdHX7zFGl5fhNQdESXIYyuws6y
 v4Rwl8NGt4a7pRd2nh49eFztqIuiAyBA0So09xPk9MeOxL6pbMQiB1ruRIl9RjhC8J
 cLXWDXpCK453tGaDTJQs1OIqimreGHZimKN1mbd9Y7Pwr6VuUdzCGyJRMDUUBoRnCo
 lSjN6NhDZmm2w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261118213745.2222570-1-yegorslists@googlemail.com>
References: <20261118213745.2222570-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:46:41 +0100
Message-ID: <179830000176.3125045.11394773466011447487@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBDujRmw9Fp0S1W7kVPXOoT+5LYSNUJdc+IlTuMGWu1wzHDMsKXS348SL5NXICj6qm16773zbzrtAKYInK4kh/AYdjPUp445FwQbRmZwLKeWeTKKshM6
 +db4xl+cl5lYsmEidF0khmcohRqEthK07hZJNfJjX72xfgD/dgcF2rnkd5p+4FH7NjSQXwiBlE7Kut54bpyJx7ejvgHA+XxzReWsfmAyDOtyTHaSXD0/FU6F
 /5utfxwdAm7+ClOwQ6HhmdJ3KpBAOUGFMj7kMee9NC8=
Subject: Re: [Buildroot] [PATCH] package/lmdb: download from the GitHub
 mirror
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

Hi Yegor,

> +LMDB_SITE = $(call github,LMDB,lmdb,LMDB_$(LMDB_VERSION))

I built both archives and ran a small x86-64 client against each
library. It committed a key and read the value back in a fresh
transaction. The new .tar.gz name also keeps an existing cached .tar.bz2
from being mistaken for the GitHub download.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
