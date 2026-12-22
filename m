Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DED606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YXgwBwbQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kqn8dFfa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2E42806A4;
	Tue, 22 Dec 2026 18:38:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Rj0av8ENABL; Tue, 22 Dec 2026 18:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 12322806F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964691;
	b=eM9mVjKpIVM8YKzTYoqxs95s5sMjzdPT+ZYmLwiocG7eWJLYnGDC/jYniT1wDso2QWxs
	 VUKp4q6JrHw/67dqnypFwJv0nfxSug0M1LCQEs0lwFFKhX7vh05ajvBYADvaRPVuCAclb
	 gKyfOHAvQrWbsJYTtAHj/sRf05Brl17HMRBkh97twHAaKmNNzCY1hOX9bNsp3984n2Nx8
	 THkgXzs7SrzynCgX22LUkPjF3qoWnDDT+v5kmzoGplCOv+t+MwQgKzZjE9Ilz5UBRMbdV
	 opxz6qp1nmkUJjzjol7ihgzmsArEyPr0i1JCHDPeSF9lumb8XVgoRIaQH48KEWJjt7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1enZYw55JsOaH6D9CZrNKOodxA4a7bXsjG3wNBb99Wk=;
	b=RjSV6QccovkxFmfPTP12VDCxN13SJCFX9wSGroTvF6w18CNw6cmN4h4Y8bQqjp5w4Tel
	 wR2xqmxT6jBpjOnXrX5wBUyP1YQ47hDNzS4P1YYfnFSb0o20JFbVxaVODFYzi2qkTrozI
	 CCXq2qX/ob5KLSIZKXFCN2/KqDr50VWx9oE4nSo7csjf3dRSwftPq0UWOGOYGiw6vrWMT
	 C3viBzrcoNQUqmsscGeGxRmqWwtblyVQz5BgRnnkcOVkOqyCtnsNPuqtpVvuSM3MQAZ3A
	 gfxSKiywpfvnyzVGHioRNGHIi021BZ0i/XQImJyu5x08K1DCYXi8xUvS2PKoZ7UVNug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kqn8dFfa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964691;
	bh=1enZYw55JsOaH6D9CZrNKOodxA4a7bXsjG3wNBb99Wk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YXgwBwbQZE2zR8s9ktTi3qux8DeKLnuG6qKztiJff6mLDS4ihLpYrfgnGjVPj47j4
	 G+QXZZ8R4Qync4mAsdSnJ0p0u4QN6J4FxkgOXxIqhq9BpgxhGBgGmqf4RxBcInXFTd
	 Udk2a6KbLeSiN+nNJjTYHkADUZS+dvcae/QHs2SZxxlD+uEUAES4sbnlkbgkKK7ntL
	 shMNE+83S1rWxcx7ASr4VvRZIYqhToOrNcD+ly2IOTXggn11VmsL6bz5/K8Lk1UHY0
	 FxGu5lXwktZc6O8VrU9VivzxEW0rBcs9Q1Qq2f2/gAE6b1K+1CWp1XhCLJgFz59MeG
	 TTFdeLKLM6Aqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12322806F0;
	Tue, 22 Dec 2026 18:38:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C109335E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A782880E67
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kUvfTL880OgD for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9150806A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kqn8dFfa
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C9150806A4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kNxAVFI83fQg4kNxTWpH; Tue, 22 Dec 2026 19:38:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964683; bh=JmhUkbuPoYWT6wKkcn5GD3afYXTqLZAC4rYNjAsa62Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kqn8dFfaji7CkHTUiwxfM7Q9aznuY/yBzHcZLq3eAG7dNcqkJ67RP2UlhtB+X6Kxy
 ehOAizhlNGaluNX4pTXHR4dHd8HcFrfcChuAJ7M2lp/7l64FdZtNCLfq+hCRzjW0AY
 tycp2ljAOAhZdqSG3RBhBjQ2+MNcA1yD2FT9i1kQ0r7pHT626/2evKoGXOIaVgE7Zn
 JdsXwSuhLshJoBhZ0AVJJ6KfxLEI3kwMMx9AvpBzE4DWeDc5GdbZWhd/Lk42dLmLvC
 n+W+zjbmbVxdaRMjaDUD295G9nS7fbYV897jiaTeFiRaHR79F0QUhpvUdxcvurA29q
 ipV9UerSfn9Lw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: francois.perrad@gadz.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:02 +0100
Message-ID: <179796467159.2252777.16988187827885195471@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260108171928.669166-2-francois.perrad@gadz.org>
References: <20260108171928.669166-1-francois.perrad@gadz.org>
 <20260108171928.669166-2-francois.perrad@gadz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBsEfRqHgHvvGy1IBENjSLrahiGEN/LfWSGZc3Tld5N7WoOOB3PjJF87XpJjjU3z+j8lQCyQVRkZGC0rvQw9f5MODuJRnWCvCU8B3KCp0hmQ4xAzYnpP
 JvstXWW7BvTu34Y+4uAgObRKKr4T3p9uhOo682UGCqS6ADoFjwMqzEWz3yqbeIBj/LCxuEyITaqnlX1trDBvtaQ9OTByeWXTynMmIdNhjTe2k7nuO9Cf0SUh
 D6TUtFAw65AdtwtBGxZCRl8x2iBaAPj10yu2AcCRdFw=
Subject: Re: [Buildroot] [PATCH v2 2/3] package/jmp: new host package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francois,

> ++          (shell linker ;lflags `-o` target ;objects))))

I built host-jpm and janet-spork after merging the menu and DEVELOPERS
changes locally. Could you explain which toolchain-wrapper error this
fixes and include the failing link command?

In jpm/cc.janet, ldflags includes both the requested linker flags and
dep-ldflags for native dependencies. This drops both and moves lflags
before the objects, which can break library ordering. Could you narrow
the workaround to the offending flag and keep the dependency flags?

> +JPM_VERSION = 1.1.0

One small typo in the subject, jmp should be jpm.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
