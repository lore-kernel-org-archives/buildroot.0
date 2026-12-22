Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D572606A33C
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V9rQoJK1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l3WLV/R+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66A5380F58;
	Tue, 22 Dec 2026 18:54:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DCc8urOUlKlQ; Tue, 22 Dec 2026 18:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F6D080F34
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965678;
	b=jg1xEAQheppFGC1Q7Uete13Xhe997WJ7Mg0YsOkIgpbAMVqt2yJBMVUSQaSe8PH/cEtG
	 q4yUrxQ1dxXaBbTBupFHmTr5YBbx7bDLcE57X9BmUzUPXbE6HQ1IF6HfN2V8zfOw1z7j5
	 uVezbpUQTWs31NXXrHQ7ONXFn37wEq4jUF5hDvIIOcP7Sms0EyrWVPUzW2THubFgenG7G
	 ugNsWScWnbkXtOtpP5xdEMrxYsCGakMOqQb/CsEeAHc4b3YUXRVRFbgUaEx4bXeD3n9kw
	 OY8eZYrLV8xnfB8GezkEX6hSLxj74I2VPV7Z+ZvjHlGBjXvV/WN3hbJXQVobA6rjScQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965678;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=07mDKGVFxmIQCDo74Bc+lN3sxVlSKH4LmBQywSiLBwE=;
	b=pCixYdWSrSwUDpqop9veNOSGdyjnqcD+YJfiHiqEL0HHg3Ky04uF1dmehHRBDr+x3cMn
	 xsIxBSt1n9kGG5woQi/V1SGNAuANypkpl7MWLAxaAKeDIhHJZD1+dJLtVtnsaV8HCDC04
	 oeSG0oMpsdQrieXqvuiDMh+mBfHRJAHA6BixiVwVduox9zEFTY2BwgIsZpV2BIOLhcGBI
	 vw51gifMczf9ss70/cdlRJs6XdUQGemMuuGVo3wXw6M6/0fAx+1LI8kcTtUkjyMOv15L2
	 fJfBEbWu68npRXrFoj5YAsQOincTIlTeZKnSkpmUKLwLA8OBg01rE/Fn1dDoVZtlrQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="l3WLV/R+";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965678;
	bh=07mDKGVFxmIQCDo74Bc+lN3sxVlSKH4LmBQywSiLBwE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V9rQoJK14epOp/bz3fAJEscIaj0Hq2EplYKsKCDcCH5UNIF8j0fepZ6gr3bR16DqD
	 MXv1F8sOaQeQ7cbq8by/hzQFffDi513xDVSsryn3wtdL1NHIhk1KNTL+UfD1w4FkFo
	 gAqNBw31mA679bM3qvKfNnF5V57TVIR9CumStpxcMZBMGwigWftIUtv95+KAbTB2tv
	 jPKT32Aeshbol5tjovZAW8swqPpGmpRY27y6H1BM3gjy2jTIZr+juHXtOrtqfyVASM
	 ql6DaF1tL2a9RyV6VBRHphgkVxS86WtbS62BsEa4ZN3D0MTMoXuXqrC46+lPxViq/I
	 QZEHQdF52NImQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F6D080F34;
	Tue, 22 Dec 2026 18:54:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DA533B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7B3A980E9C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MSJFIs07E7fD for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 67B2C80E9B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=l3WLV/R+
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 67B2C80E9B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50IxQnRgW4Wdg50IxeVrX; Tue, 22 Dec 2026 19:54:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965670; bh=L2DpFlbPVqyWbshVkSOcdeVbvEmBKRI9OcbBSIrIkxA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=l3WLV/R+GERfGFKKRPVXlBdnZqlWzmI6htEVMn+l75h67/Npl0Tb/GfBX97W6fp9/
 X9/aMLpe5090CL8YVRrwJugT7NwrG/dr4oOs9WWoGDJWSbD2c60lLhqirPVxJTEdPC
 6N2BrgochZflhV+eEmIZiywjT+Gw1gVKLfAyUzhdcRL5r6Iq3F/gbA3sxk/sTwbE/m
 GZ6fTegYUXcsvIiS2jigdYD2BAT5sbbrh4h033+a7wjRZ7NXhMfdfJWE+SjY1s0OI2
 mr3LkkulTi8c3cJrUQWlZDuzNaMs0aZZWLtWsni7OUmLYPWhwSUCop9xaRoL27GyPl
 1DPVAPB05cD0w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: shirokovalexs@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:29 +0100
Message-ID: <179796563092.3605261.18442128221676921835@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260217194556.4808-1-shirokovalexs@gmail.com>
References: <20260217194556.4808-1-shirokovalexs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP/fwIX/vxkrF22bqnMc5MWqf00aBG9U4CHfJ7cyuG4T2XMzjtfUZB3qhWjSrDB/rC0BsIOe7dlY7Z3K2WUOYBP41icl59gbCYmc5pxHFQDV64r7IsS7
 jxRU1CpcNjMkXpUATRAhUNh0vSNWMFbJikfFQQdIAdlX6xQer1jlwTPgukZ5QOy2+6ZWYF3jk89LUrMxiKUwD4Er8Lpy8oUAdMHaBeK4QEenc45FTQfwjp4j
 lb5zdDQvL2Md+dt0Cn+ICzI0X/5ETkySvYIySirwIcg=
Subject: Re: [Buildroot] [v2, 1/1] package/nnn: bump version to 5.2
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

Hi Alexander,

> +	depends on BR2_TOOLCHAIN_HAS_THREADS

Commit 1b8cd6665b already added the threads dependency. After resolving
that hunk I built nnn 5.2 on both x86-64 musl and SPARC uClibc.

> +NNN_MAKE_ENV += LDLIBS="-latomic"

BR2_TOOLCHAIN_HAS_ATOMIC can also be true when the compiler has
built-ins but no libatomic. Could you guard -latomic with
BR2_TOOLCHAIN_HAS_LIBATOMIC and combine it with -lfts in one LDLIBS
assignment? Please keep the unrelated punctuation change out of the
bump.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
