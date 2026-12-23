Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33AB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YXLFvlJ9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kOKjxOfg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F37240B6C;
	Wed, 23 Dec 2026 08:56:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YYFjlRZ6Qz32; Wed, 23 Dec 2026 08:56:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ABB3A40B6E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016185;
	b=Y2EOn8SEUPpWTlQsrxNOJzTzbpZXvUe72f+1CSQVvBpYFNsrj+Ztd8tWAxT1iydmysKe
	 LJ/lG4cYdEmWpOpid3z1d5AjSzpt00AVsqioFoKVLXutjhtED0kB+7AubpPu3O3DmEn6o
	 4WkFU0V01f0/n6GQRfbcpsPQ8dITsZP9IOsPJwHwSPF5IllzXuLhBS/8X7a0+Nkf+5niR
	 Z7kYYLyebn411Q8VhrryKWnFaruNwSaPqaHFrNieulGMgP8jJZR1nJN0Ffmp8CCKhqe9s
	 nVl26wihlynPB01WNTOejMCWtUnwwWZcqaoQhNJCuFDkagFpAvstj5SEx6TelNT1FVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fVZHUIfcMTQv5CEQV3h2iOaikMavGmtUlIpOLtG9V6c=;
	b=j8O9XKM6fee4v/LBli6TBMXeXsBHR2RiIYz/n1kwJj2G4VK+fDOAhJTs1HlGQqhULStZ
	 R8m2X/Tdp03M/ahxzOWc4A94rUyxA4sPtQJJZyOgLF+Dq7mX/T3o1nQxxiGx6yTXiwgPl
	 pkql1+a1zJmT1uOoSFMWfra76QUJw3Hz39KPBBdQi5rV2VGK/JFZMnbQkODQYLkwIegl0
	 YM3ECdrhEaqIrTqfi1gpQFW6nQurGX2nk0RJEpJtzXbCqtdGJ+mB6mEoekC9SnJ3Si1pc
	 PpgZpofNguYz2HpkRLT+m92IOytLmMGyswzGMnyegOL6c70D/Hg+CoUXhb3ElW/Lqdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kOKjxOfg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016185;
	bh=fVZHUIfcMTQv5CEQV3h2iOaikMavGmtUlIpOLtG9V6c=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YXLFvlJ9D34KguqfDCSGFSy1BP0a7D4s8LLTRBUceZTQMWO9i7xhf8mbDBcyOvFIX
	 5+dhn1pcP6ChVLgMsLoOaEo85MLTuexAvalJ6f/PiQLwL/Q2zFyWrotufuayNxJD1K
	 HcWWpbjMckJ/vzrtdYKZyAqOfWSQRxoJFb1c5A+clcTyC4YLtt8NIDQv6AviI3qI7M
	 WKjRxrn8Ft5U9VjNc/48dK4QbhwgLJc7NyOyU4P68whtbKB6336PK29sFSN7SRfKMz
	 ZyPoM/h9mK8/sU2wgpgIiNMRVhH8tedecTsJHAktuJQDWsgoj+ynLFheDOq32xWT7+
	 O+HPbu9QVS+0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ABB3A40B6E;
	Wed, 23 Dec 2026 08:56:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C987E2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B04D24062D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O-eJblRBZvYF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C78F540B1B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kOKjxOfg
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C78F540B1B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8xx4XL96VShgI8xxh8fB; Wed, 23 Dec 2026 09:56:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016179; bh=tQJWN+qRDsdLATVt+fHDbs+lPy4bk5f+2C+eZxOSUsY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kOKjxOfgRbYZS993/Ci3u8g5S6PNLFa2moACYqlEInMGhtj8+Wgqw4ZR8XgglfqqD
 1+rD/tKieMQBCysEd2MTRMSoNseRlax6EAts1SHx/3DpXVn7fJc9yKyvmit1FBobiQ
 A/QJT7MdSl5Ypz/F1NooAino9xLCSNfC2XbIfiYUoNnLw7C0NsklTd0dYb/fbC9+K1
 CRwcIZRA/g+ooNeUy1rzaCucAnFDAGvTU0cn3x7vnVEb2T2wG88nhAhZUQqrptW8Qv
 GO7aDM/VLQ69pDWXTWvviSIyCY3AfF+HfE/AHNTTNoo6j3FuYdLfU0ea3cCGJK7bsj
 UBs6Ws0W1V1Dw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:18 +0100
Message-ID: <179801602306.3730859.5740303245051493090@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-9-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-9-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDzwVsrNOxBYj/wKYuMPX4I3B4Gfl+Fk2buqWy6U/zckD1aTyPXbmVheNhD8Wjg2mnMLqlw0tiiE1p5Su4l//PpFBFF+TVacxqu7n/OuTBXXX+ycE97f
 jSQTe+tybU/o3t+dEvTPXpP4zNSGHWw/oZzzH5E2EYH0D8+dqUvqnS27I2Yo7X9mldJSgEbLihl7ZPWaSn7alFFvsy5/2951qE1ZSqTrvf2tMTHEhMbKoGt8
 duY7XPQZeeqpqHjbvPlBxPUJ+UzlHgbEBnB71cGJO8U=
Subject: Re: [Buildroot] [PATCH v2 8/8] package/libglib2: add m68k ColdFire
 support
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> +LIBGLIB2_CFLAGS += -mxgot
> +LIBGLIB2_LDFLAGS += -static-libstdc++ -static-libgcc

I checked printvars for 5208, 54418 and 68040. Both ColdFire
configurations get -mxgot and the two static runtime flags. The 68040
gets neither change. I also verified that the cross compiler accepts
-mxgot for both ColdFire CPUs.

> First, libgio's GOT exceeds the default 16-bit GOT entry limit (8192
> entries: its .got holds ~12800 entries), so the 16-bit R_68K_GOT16O
> relocation overflows. Add -mxgot to use 32-bit GOT offsets.

Could you split the GOT fix from the C++ link workaround? They address
different failures, and the second one would be easier to revisit
alongside the GMP and GDB changes. I have not linked libgio on 54418.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
