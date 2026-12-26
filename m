Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C452606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nfJspYYF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=O5BBSpHU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE16880C7E;
	Sat, 26 Dec 2026 15:44:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OP4FXieu7PR8; Sat, 26 Dec 2026 15:44:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D00180C67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299845;
	b=LSbmeO/89Ml8y2EiW+BENVXWfclxfMjXiML7aoizcdPM6vs3TXsXbm3g1rfbFsXoEAwa
	 U/PzuBpsa43lNNz/4m5q1yLimUk9S/J33p+MWmghsssn90TE9WbOcG4oBgYF5J2TvfheN
	 Mm9dy8ZywbPmIcJlvDjWuTiy5yxLze1FKRadpg9v6lbxWcaN4zhYfx/eSrL7mutWEYtIj
	 t+e/aH+GgefDR3apWz1xKBqkvT0915qYFVrXmJvb0Ch6QxyZut93YMHQBBvd3mAF+0HiI
	 nG2fkPVAv2cggoyM092smsOGp1sx4Ytq7USRfbx3mBtiYwF7vnyqitVwxuIUJRvkcYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ck4/2h1ZEMg/ZknxCFF25FwiKTr1VHR6X1dRYuOVmzk=;
	b=IEtKlTF8i3Mi+7GUeSQ30RpFUpxsvgLE5odJdZWcZmuBkihXFjYpR7N/585AOAghyXnp
	 dhKH7iLsmifrSh++YNI4CFfqj74SkG4lLALhE2Kz0pkCqzYRcisOdtF99Q8pU49YJyg7T
	 mONrvOby4GO+BJOCZ9a1FLVrjS5enx2CEB0Jxw5ZIimpmnX103e+HEAw3cIGIOy1Se4bk
	 WbXpv94YMRDs4K7LgwpXWNJbZEjEjdB/dADUtIj6m52jvth4zoA1n3JSuwDNtWRQ7tN/b
	 pJ7uLV+YrD4gFpPcV4U0/I2sJ+TuAdEgKzpva4HRKKQMt72S2ZkzWSVNhMu3QW2xFkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299845;
	bh=Ck4/2h1ZEMg/ZknxCFF25FwiKTr1VHR6X1dRYuOVmzk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nfJspYYFEvUt4PKkV+kYmiaHx9H77168jcjjaLzFIEku+W9vT6a7W9YRdJKYJqC7+
	 zZcjDjtygKQwdp7lVzurCbmwojIESlyotuzgnXpwuced20+VWcqCkaBmC9YbHyCpqb
	 1l6sKvm3KnCoAm3I1KxjYPcHJFJ3aO0f2ct7x/DipxjZCwo3ln64JkhL8uv0tZlQUn
	 fRM9+h6qZuYf593R8CzhDcH2QeLm9un7Cm1CzOimajWx36kpYCS1fyFiHLKSyv5DvK
	 UAnwEmt9q6MRtV3Hgs5R+IHLGHj8WbLYxLf27h496HeI4hKfR8arrIyWYuQauDKCQN
	 8nLAQjkXgRx4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D00180C67;
	Sat, 26 Dec 2026 15:44:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BB919A0B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ABB7740556
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m2St7tWx3ytF for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7D47240543
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=O5BBSpHU
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D47240543
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:59 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTw3x8CJlct6mhTw5xIZdk; Sat, 26 Dec 2026 16:43:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299837; bh=iGO2pLbMyg5sJEH3Naq3bP2Qxc3IwQRFMmn5OjpLFFg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=O5BBSpHUL7lrpc/zM6EMMwelBJSvEiHvMwLRyIggewRf9fAQG++pyr7dWyvC6D0qf
 /bCwCoquhFAARxXrSbJBwbB7shY8palKvY1W5KAkP69QZEZ6R0cmWQQDjf/J2GiT5R
 6Czja/PvRCj3hrk2rLlJp7IYT0uyOsrMwiPBsZ+qKcRSrSM08XlLF0xYZn4M+A+F7c
 W89YnOtMTJlBu86842Btf46o0Fw+1bbI+Ysm79/RB0OEoPpeqZnmGbFagsoSyveUks
 oXWa9uPnhcuoMbAt1dTyFTwkePXQBG8U86BlMM/SjI26edmBb3KjoMHJOqqgbawyEU
 o0cUyeSM4wK8g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261109114006.3996712-1-yegorslists@googlemail.com>
References: <20261109114006.3996712-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:43:57 +0100
Message-ID: <179829983745.3125045.4628240138765401389@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAiUdyx7zTGtU5qQNoyPa5QO7oTrlQHQ6pZRlg7X+Hxie+t2EeMbh21nMgoxttJcU24s4AV1jDlmWhSU5muhK1RIF0Pg8jxARG9Oi9Zh3qjCeJjJGC0z
 ucHFFp5mdqu7uCcGW20hGhmSerVXU44XnCILPe24DczjaY7vY8FfSwaYqlJyysvn2qCabKvEb68wIiqs6S70w34uSyosjy01nc0SmXhPBWr3nVFXPxW0OR/a
 xEwEiEllNHSsqdI0Xb1FJLuoEODW2dbwfbzpoBa79D8=
Subject: Re: [Buildroot] [PATCH] package/xfsprogs: fix host build with
 host-systemd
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

> +	--without-systemd-unit-dir \

I exercised the two configure macros with fixture systemd and udev .pc
files. Both directories were detected before the change. With the new
switches both were disabled. I also made an XFS image with each host
build and read its superblock back with xfs_db.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
