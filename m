Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626A2606A685
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W1nIA6Aa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dZ7ThLge
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8DA4F60A72;
	Tue, 22 Dec 2026 17:45:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NRTyEW5J_zpU; Tue, 22 Dec 2026 17:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D3FD60A44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961532;
	b=b7RSQ/wEzEWE2f+71TrXMpt3N2k5R8xC7/syNUmH3LurizwuIhBgM7wdNw4N4QqqqdMk
	 nMbEi+nun5P41Z5tXq9ue7YWjSMbeKz97g1Nh6xkmYVb8wS/4fQKSf4vDcvzvYDrHzfNM
	 OnrX9vERQbnZOYvGAQ0Br6ycYjlAOv/9gn5sly6cFFtyrWg7FRLm49m7TqYDsBQhgbJMZ
	 Dn3T3jvCni98TYO2lrojjnBqSoanSpIN4Ns1HWqWv6HutVXL6EwOL3Uz6eoBqsILM9PAK
	 ztZ5gQijDh1+GOW3ZtyxuAnvenbH4arcmCucg2gQwNey2Tcc1fWWjhCk6uzaWeQTbNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1FRexj2iszD0/XSiTsZzAn/kL4+WSrGBkiE6/Dm8vX8=;
	b=thcVDuEDIdVT9zPzbDzEJfjJej6Ipq2aFWZtnLOWt91tluAJeeioVpAUfwPFDPprmGtM
	 hmM9q3ocGDmjkeZovv7v4Xv2WtO0gV8S8gBzfxp8ofmQnHL+aBZ3quRmcdBQHqNYZePeX
	 zvRNwUMvc+Hgdoqp8/dUe6DeSiKAkbM248MviJh/xyjpaguHV66pawVta7FADoYjTsKTb
	 ooyhKTQPoqYoB9pDDQ8Izfr1bAiyzczkIzt7/AmDulb+Ly5MfA448g/St1mhDeeXXDu/r
	 eiHXE4WMG7vch8o8xSenvqMywZhuY+OQ/JW7ma3RLziAmOA2horLwA74hUPaoEzJWoQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dZ7ThLge;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961532;
	bh=1FRexj2iszD0/XSiTsZzAn/kL4+WSrGBkiE6/Dm8vX8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W1nIA6AaCuqOPi1yMFB0gYH0VEIGg7Cf//7dn8pUFv//fZLVPcqmRryC2CxeapyXI
	 D+xYZuh6f1ID7FRFT4E1vYE8MPQTmUBLa0AT2o9yzLhJIBny62Njd9DFkVSpXTwxMV
	 9H28BOYgw5qMYBrTVpduU/6Dn2QaqSYcgtRpAPF3Tndmt/COLGkBPdEkbrSnDWzDNz
	 gMHgsV1+KZTqOp7yD1ZBzRkA4tCEKLFrS2Lb249b3qIil0UQg/RhsYxgQvopHQDJvN
	 Vkqg6h1YL3r16Khd5SefktIhiZ3Cg3RdFTylZSJoFjLf0NXwuh4rhAxg7mvEDwSFR3
	 pJzqVAAVI540g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D3FD60A44;
	Tue, 22 Dec 2026 17:45:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 556C1D31
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B263608D2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L8Wqmu-76Cy6 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8AFA76087B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dZ7ThLge
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8AFA76087B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vQxQITvW4Wdg3vQxeFWo; Tue, 22 Dec 2026 18:45:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961525; bh=izwDk43aNsUF6pOdtHhYtQZptGZcbcraFAv1EaBh8rM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=dZ7ThLge/swiUAg3P+BcleYmNpeRndzEjoffG2hNH//BzV6kVFxSe0XbRzfa7fSJq
 zBOoxpKHGLfyi9n8CVZeOZV9L/5k/R0ESwh2ID2PT8ulN5oI03TQN3oi2+BZZj/gxf
 l9AVRJ5NnviP86Yxmm314lqtWMIzhkzxnzVgM2FTJKhk0/jYg2o8jsWtnaCezhqODp
 nb0YxK4uINcbhjj6mHq58RV1TAw9uwk9tcSG7cZetpdDNutUduALd5le8JC5eUm3kE
 OAhoHcNSr+DPFVbm258NQvFyudiMSmMQ5JLs8Ag84p0cFcmi0iZ3R/0F7NSsZFGZY1
 cQBGALlBUHK7g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:24 +0100
Message-ID: <179796149620.934420.15000509563876732530@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261014211049.490297-2-yegorslists@gmail.com>
References: <20261014211049.490297-1-yegorslists@gmail.com>
 <20261014211049.490297-2-yegorslists@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE4FIxeU5CQZOb835s0mO+VfaEDW8lrJvdR9K9U1h83K0LdyfKMEcjnNnyBFiJkq2oov5UMz0Ojp+uwRs1ho9L4xO1xBtoeBBkv3uncKtSXkA4eWCHhJ
 geXFNAg3ES5XaQmn1atjZdDF50kjEMJL2t9li8rPLLCprmq5gpRJ2dHEyw7IieCragoduS2FnLzMdCaCGIwvOXV9Jf56HO7YaILTXkocUiBiLObaqJzjIL11
 35EOUHUS3YVYyWYJNDBL1kK0mQqWTj8vdVQKEO74Hw95yBKmomy6yRlT/MR7BcpdEGUmGIqSyDrcWOy3btPVeQ==
Subject: Re: [Buildroot] [PATCH v2 2/3] package/python-zlmdb: don't install
 the vendored flatbuffers package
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +-    'flatbuffers',
> +     'zlmdb',
> +     'zlmdb.flatbuffers',
> +     'zlmdb.flatbuffers.reflection',

I applied the first two patches to master and ran python-zlmdb-patch. In
23.1.1 the resulting setup.py keeps zlmdb.flatbuffers and its reflection
subpackage, while the top-level flatbuffers package is left to
python-flatbuffers. That's the right split for branches staying on
23.1.1.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
