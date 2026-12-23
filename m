Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B64606A685
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lGZ1Ouzi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GUN4UYNc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FF1E40AFD;
	Wed, 23 Dec 2026 08:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 44go-Ym_YjSq; Wed, 23 Dec 2026 08:54:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1DFEF4062D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016044;
	b=KRiWZO2v+iRj8cDpOaJ0W/DUi0n2FOdFSfeGAzg+D6PjDtqhDazpNkKhhNwDzaE+7XxL
	 Z5jmhr9pD4k4UEDKUK2LLDWxolXacvFZxGCGzW7dsjx/xZMCbb8bOgy3GcNCOKsfPCYvk
	 BJ6tTF5qlU1UvFOxEOkU8LQinlxmGFKNGp6gO8S9LCcQuF0TM8KbreaRUqBxEiohFh5UX
	 ofJEmEiq3tVgV8CKGTyMy+D+cj8/CCMf4r0xTh7DZEOMn7EBZmpAC9PKCr2ME583MufDN
	 T6ZfkzzK4WbZ9rIxL5EC5M9WhTiL//dipEC7pq5MjvIBZur1c2z2CkPuK677h5Bh3Tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LxeP27XeZIF0B+IwNyBACjvyO20u1PDnFzG4lrc0Z7I=;
	b=aNTSd9iOfhyvIVsFpDGgeFJBsEhFJOy31ciLH/E58+eS/bH3GV44wQYQZJwg7mzd7GDo
	 JK7vPt4pkxXFCF7/2c03eQ87wcNLGUOEsFZ7sxt4/ckOTS6CsE7gwjuMyoGoZlYt50Hrl
	 00Go7TS+KaWZJYMRgH4zTQdG1WTw7RiBjq/FxIoWuuFaWov2fPp5UoIHH5kzLCH8iDoNR
	 VOUm//3Wm8T79hje417WUMQiJ7+HRw0FSLqQEY+E1x6T/TzRycgIWHQN3fWOE29Ev00ND
	 Ovic7kMT43H/xBUkQZcM/L1LiiDxWMgR1w0si/AApy4ER9Q4e48wG7IB2sYB0c8iz7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GUN4UYNc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016044;
	bh=LxeP27XeZIF0B+IwNyBACjvyO20u1PDnFzG4lrc0Z7I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lGZ1OuziFrqFhIYzCXd2I8ct6QT7vVvC8LIP5gMhqSAFj3dbnNcK0Qg8t6BrpBEar
	 Q+EzMVMEkxiwqM9wk0tQEhvY9tT0/W/XuN0VfKcFluHdZBmEvYxbn2cr2tfGuebmmR
	 zmY5X6254fVn1UYirEls+psMTb/UpyUILy5psEHFGjOOOUQqb2PqdabVOApg78u6b8
	 IcqfcfePU7fsrRcqFCYYpk7WnINUH1TBRWmnN4km7Cir+gHkUVAb0CBnMyxQ8BhKmL
	 u6borkFw4C5cmSredFPDIaC0yhxqYZRGiPEBc598/44ffmHI3w/40k+fkCwjWu5o5E
	 5ZTZxrLbbsJoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DFEF4062D;
	Wed, 23 Dec 2026 08:54:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 402CA3FF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2114840AD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XeQtHqSq2G4a for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B3FB4062D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GUN4UYNc
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B3FB4062D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:53:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI6dx4Vic6VShgI6dxh7W0; Wed, 23 Dec 2026 09:53:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016036; bh=bTsZ/r15GbIUImvFrnrztrxbtT03VnQp6Gcn4ytVJvI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=GUN4UYNcw4NFKfCtxRcLUlbw3JGbHJm741VDgPfvVenawrbNQ/ZgpSXPcF+v2U/Fl
 YkhY8XP/kAeqP8Eipwe96G3IsHqFcvutDBht32dS0O12e5gUrE4PvWKdBJPhobFe22
 lNlCS9FXkQGDb7qcysKsSFQGfoLGUvnfysm5wy7WY46fveA0jcEXdX2z04bTG4J8j8
 8+cwyIdWsq7rLujpls6BWgYDZa911XUHKdyD3MRDMDhFo8EXp1c1Vm0U3ZVshyNpyV
 g8dIprQcvwXVCcZ5++ldV/OaZ7LQ4NxKELiSdmTFNuxDdYLz8GdDUamrGWhqD/JYhO
 W3hj3IzT5PUGw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:53:55 +0100
Message-ID: <179801602103.3730859.16809512093403783810@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428171844.2596-1-frcomdev@gmail.com>
References: <20260428171844.2596-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGjCg2D97iNNV28Ry9IAteB9abE/p0OT+UY7AsIh3ELZi3vhqqgLgfpkc5DvsUB1lNQ4281YYtLgeoOe1Y/aAiEp6RuZQZEfFaIEZFWo6qhGUvHGmxQl
 /l557x8zeG4s+dQXopj+mcKuxZJj7QJwxfDx3y6JGNQ+S5YofHvUCpFz7Axmt8r78SX1U0cawfb0ZTGZrovMBb2Uw3Hd2hrf4vs99FM64WPQueIUWantRCOg
 lg4/8XZKdUnyyxgwBNJuRA==
Subject: Re: [Buildroot] [PATCH 03/13] package/python-fpdf2: new package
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

Hi Alexandre,

> +PYTHON_FPDF2_SETUP_TYPE = setuptools

The 2.8.7 pyproject.toml lists fonttools in build-system.requires.
Please fold the dependency changes from your May 4 follow-up into this
patch and put the host fonttools support first. The follow-up currently
expects 2.8.1 and does not apply on top of this version.

> +PYTHON_FPDF2_LICENSE = LGPL-3.0+

Upstream specifies LGPL-3.0-only in pyproject.toml. Please drop the +
here. The LICENSE hash matches. Also, please move the Config.in entry
between python-fonttools and python-frozenlist to restore alphabetical
order.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
