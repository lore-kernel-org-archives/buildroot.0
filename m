Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DCE606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m4Wix1q6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VxouHAPc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF48F40B6F;
	Wed, 23 Dec 2026 22:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1cOD-GgL34ar; Wed, 23 Dec 2026 22:57:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E779640BA7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066645;
	b=lgz4ZY8a9EI/lCqlzQ091eVEX85qB7iyax0Gu39DEXqZOPPMAU2UiDdpmayaZOWWoas/
	 WkF03D682fgW7WjhVZFL+xDjkjpmDyKfuvbPTblYOUd1lBJnoPcHogvf8kYoHH2II96Xk
	 qUhZDvFISb2mRVSqo1uWFg+cqKUQsQQ5ZAANFT+5o8Jiyl+py7JK7DfKhrzPJPwFN84dw
	 vvF8HSBfdHrsFi0CKlwXDh+KlIx1/39I49Dfjysqs9AaBtOT2BZJZ9VbbvKbhzdddlKHN
	 SIQed1/gPtIpbnP2OCiyblbLBae7CpbR/kd1GLbWVhNTzFdUkGwUwwbIxKXVcK/MA9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2ighSeOzv3V0xEp7z+xSN8/qbB4Br0ohACFIx270NlI=;
	b=XAgRzUbaKG+koTNoiojja92JPnm11MoK9V68c5PkH8lOM5bRwrrotDq3i1igyu7frueF
	 oDCHhQYOVMjcQi7APptabWQ6bRlEvHYFqDKDBRrwIt1B7ApBuw82fT9cu11ROzxHH+r0g
	 AIL2lGb2SF/lbuRoD7NbZvdj6KRyhAMH4429gw29c0NBeG82pJEX4u30A3je6ueU4avQP
	 ReIXzq71q8sBmMPmIXNi2gJLdhjL43cXVWUBeJA9o5ylJUWDnsl0RbT9pf49u9j03l9Mh
	 joF08EFHqX+Z7D9CP0GGz5TlT6jWY2ykESJcyasqBKN8JQgEbEQ+08rqnY8/MkixstA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VxouHAPc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066645;
	bh=2ighSeOzv3V0xEp7z+xSN8/qbB4Br0ohACFIx270NlI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m4Wix1q6bkJrkLrplJ7W6gL/v0WWLk4zux2MzvTUCw84X574y/Fs72muDk3fOG7Zu
	 67I3KL1V6Ro2ss94pfb4NLl11LFSLYKrxEHgayoXNQaH04azM/jHnovTX7PJynvSnn
	 h2we/meULsTc7SZOhBJhhLmhN3bft82Bb8KO8by94ypzA8hFyuDSu/xvddzooRMGaH
	 EJ4kEMwnXHm/A20Fb34VlzIQUvgAJe5Z7R45vYRjer76HqkR+nar0Teij+oUWCbKQZ
	 +lnWvG3+EDDZ4jveutBk5Te3X/F1tNcmoY3O+v2ztw7bvPGSpHfmLaOvONiiVhZV5j
	 VTqYlOEST68VA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E779640BA7;
	Wed, 23 Dec 2026 22:57:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 80B8C1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 72E9840B6F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9mFbqbOwBVPf for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71A9040BA7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=VxouHAPc
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71A9040BA7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVGnxShTqFSE1gVGoxPwUI; Wed, 23 Dec 2026 23:57:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066638; bh=G3pbCjlXowi9J/hMgUTQIL42YHEkTKIbY0tQ7Z2PTdA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=VxouHAPcHA+vAMK8M9UAAc9g5+amyJTng9eYZ3nrCSmOo8WLo+5LMn6K2zzChNGLn
 lcOYPwbr6bURy26PEbLkXjU+fWANgGQTV+lHT0Ap3Fe4BId6N+s8rQrqLjz+LAjm/B
 SIsiniGYBH0l9ft6g7KCO59Kedd1EPjX08wXQMc/LHcOA6YEb2VR5PeQgZRUgkxg+w
 ldI6oKeZ4U5E9JhKFmPP8b/YMvgJtBWooRupNdJTKF2r76gURFFASdFDMb69nB6rBK
 ig2/QKfZzRhtHRTE4/tpLLNU6v9m2wSYLKMmKnzftCh1RkblsGg6f2zUxBgMl7Wi1V
 4yeuicGzzoWYw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <1ef10064377bab30363c372eb685a32c984d92de.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <1ef10064377bab30363c372eb685a32c984d92de.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806663869.962175.7122861145112218824@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFln1yc8Ow7ehikyx1B3HBoNsdaOl8HkaKRTZbJOxJ9tq5/YptLIjVJ818UrJp+dQpIv/knBB7IIEHlBkk1IQRcQVEA3ckH9y+aej0uJ6Eh3/siIhbLQ
 EdzEjKp08QHpZ4QKUk06mb3tXcftFWIRPS5AYzAkJxcztKt+1dGEnV+7BI+zjn17cGv8zsaqSMG4Yn8/HWKCA5q0m5KEjA7gnhlsnXWJrlszVONvGReZjEVO
 3IQWH2LYihqOabQrPTuZEzrAYfIks3cukXv955dJfsQ=
Subject: Re: [Buildroot] [PATCH 17/29 v2] package/boost: commonalise list of
 libs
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

Hi Yann,

> +BOOST_ALL_LIBS = \
>  	atomic \
>  	chrono \
>  	container \

Please rebase this on current master. Moving the list conflicts with the
current MPI configuration block and the Kconfig context around Date Time
and MPI. I kept the MPI compiler wrapper settings, the configure hook
and the current toolchain constraints. With that merge and the rest of
the Boost changes, the graph and regex libraries built for x86-64 glibc.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
