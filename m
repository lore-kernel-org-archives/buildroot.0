Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EB9606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P4d11IXu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Wax0CiGd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D89D960AD6;
	Tue, 22 Dec 2026 18:38:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r6ovimHpOGGs; Tue, 22 Dec 2026 18:38:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0267F60ADB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964733;
	b=o8S7QbALMHyJi8Aljn5pW3ZUZH/zLziML782w+TwqrpFBdPqJsvByB4lFdA742b9XKKK
	 Qt6SnGXudEMzzxW78TINW+jkk1fEEGX+ttI/j9AyatZwXZwcvmq2t15oiL9x0PYc3A0hQ
	 SNigDraCGI8m/mzee6a+DKKQuUWwkHP0rzGRM5snkoYrBsgSUXvd3AFh4e4ESSd+o8CUx
	 c4OSrHpwAs2d90XFGfvJRkJa7qD71bSvEK7Avn/52r0jhDNR2j0VMh6cWg1FvNHeo7RLy
	 XUFK0aeHb/qIAIaBqnvqflPfxx3kwyfl5qrJLxM3mGZGbSFfkJNwAQXndxOybtaAG9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WTn/skMJGMwWfwJtcofYmSm8nuY3PLCubxNqms1opDw=;
	b=lbBx4pirffajzrTL/f37wIEUQci3PaVicljsaC1Bse0naJ4n/uvPvrWNfbgk9CDRyW2d
	 cXBhg36cWy5RLz0gbt92tp143oeuYhvn9U/otNPpFAJfbPvN2kSTbDyFN/+2lkwuRm/zR
	 9Tp9UAhoqfePx1Ww1oD88jP9GqGQOmCgKJVUJXXyOELJHFq7OTjNDTTmoNz72i0dL9WZ8
	 twGzzej/vTbNHrTxR2CtiI3kqSKiRJMkrL43riA99rcRqTAB/CtfwHAF0X6x63WqGfwgC
	 Hw296BO0062BbJHrXL8rVpB3h4a5Ks/m9dz+EL8OCyWUPsAm82Y7QOEd522z9VOeohw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964733;
	bh=WTn/skMJGMwWfwJtcofYmSm8nuY3PLCubxNqms1opDw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P4d11IXuuuJjINmYci8Ll9k6F8FsjGi/0CSyODXHlQrPLbaR/ebgrjc6dcAaxz97c
	 jQ7dwSEqfMwY++RUI04k9Jeb6xd+0LIP+gGtH28+F7Ufc8YqyeukHIiCINEFQJWbJX
	 5Q361yKjAGPRKR+Nbrjsfj2rChUjCju1jh/YKY/ljj42YtERdFNJlDVqXpqu/PzfTt
	 TCOCHip4OIBKPUbtydYXID6II1VL4SDFM2hklxLl0QnHDyLsJ3NNOzQwRn9h9GU0YZ
	 ro16hPExYTVunxLfdf3oNMMefhM99oAoyQsv/md5+KFWqUbq6tYapIgsoNPf3fWudk
	 vuJNjcvKdrhAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0267F60ADB;
	Tue, 22 Dec 2026 18:38:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E61D335E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D83C1806A4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y_Rtqx4hsSy9 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E920F80E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Wax0CiGd
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E920F80E76
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4l5xAVoY83fQg4l5xTX8V; Tue, 22 Dec 2026 19:38:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964727; bh=c8UvU3ao+qRnjQ41LHpwZvDrIXmdjbV6ci2ae68scTs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Wax0CiGdWr2V4NWY9dGoPcto66TrKxEyEDBwZUd2AYSZzfpfng4bxfk6zpY8L5uWH
 1QJmTQgKVv3T8WPHbEYASS7QrAWnIAdJmHz62+Dd5sRdTDLC0ZnEc8F6GBhUM7RFDy
 lu71Rkl776sReVImnclI5aRgB5psyAJfvAPLrkuSxLBCg6bhf89aVcSlRyHDoScq7v
 88dcpPZpk0uwr2Nx7Yf/GWvcXLv/5WvV58EqvQldUge7oPoTU7rcXufu1Zw/omnb0e
 JiDGMcSatS/e6jfYQ7K9SlTIvJ8eHgll+HCHNLmGValzIaSjF/jyEJvc7NPNdxG73Y
 I5ZFxI7I1JV6A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: mooz@blockos.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:47 +0100
Message-ID: <179796467229.2252777.17743355814467773221@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260408100528.468929-3-mooz@blockos.org>
References: <20260408100528.468929-1-mooz@blockos.org>
 <20260408100528.468929-3-mooz@blockos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHSzP90L/nC5PloMMfyqx0cYX/S4+bHyxyWcg2Xn36fzrgmBGmFqLBJ138xK31QS2B0SiHzL6aPays/Ig2kmqjo5ai3Sn4iUTPyn7+wMlj37mR6aiITd
 QzGwD6yx+T6Fif33+rzCBuok69CPwZlD28qlXiuO0958hSc0FWuU/bj47YHbWhGXzuc9K2jCY86dqmhYDo1nqQ7fLxW+CggVvuT55EkShSxf3xt3sF7zkHVI
 BLcblSp3IIPpgb62VmNR0A==
Subject: Re: [Buildroot] [PATCH 2/2] support/testing: add rwmem tests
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

Hi Vincent,

> +        self.assertRunOk("i2cset -y 0 0x49 0x02 0x5a 0x80 i")

I ran TestRwmem successfully in QEMU on ARMv7. The emulated TMP105 is a
useful way to check both the CLI and the Python API against a known
register value.

> +        out, ret = self.emulator.run("rwmem -S 8 -s 8 --mmap /etc/os-release 0x6-0xe")

Could you put a small file with known bytes in the overlay and use it in
both mmap tests? The expected bytes currently depend on the exact
contents and layout of /etc/os-release. A change to the distro name or
field order would break both checks.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
