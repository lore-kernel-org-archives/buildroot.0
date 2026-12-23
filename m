Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68382606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aNb00ee8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=F5A3uHX+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4085360B09;
	Wed, 23 Dec 2026 11:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IgRLMX1DDGy7; Wed, 23 Dec 2026 11:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58D7E60B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024234;
	b=a6HaxilxJB9x5kZnmwoHHmqdtEgKW8zN0+Uj1h12AZenag15Bnw+Cqx2e+76gmEZphRN
	 dfyEL/ypxP0qgcs3BgZXKcdRAW8J/Of3Cay3bnasl4EtPFNKzzBK/gzH5yE+lq9pPSyD5
	 P2mrtM2ke8xg91KXkDZXtRJh6kQYdz64m5Bwh4RHpwzxGsMCAG/pYr4gseFQ/KWEYyLWM
	 A8IfR6tBeHEFsX4XNZ2hg+sVL64Zl8jEubsFlw2WWl+lGUwzGo7V+XEU0yTgQ469ZXp4P
	 88zNFos0tyM+xEg0pBp6xwQyJ0bk7MZo/MqDf4EQNyT1MAQKX3KFPuW4Tb15i4ezvKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024234;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uRgB0x8qWqshAU3WPvpe7OYadv5/qHOm3XHQr2DzmSI=;
	b=skFJwn/y1xe8YC3yd6AfGHa/khlO3qUjtmotKJLSo3QfvNJbnmfJR2O8LN43JbAmEjpz
	 k8pJf9X1tD5pZM/OaMNc57TBD8IwCzl/gdt/aXBryYVRDRN1qFkiEFQiPmI6JbtJNRAJ2
	 PAF5SNFelTT3tHhTqATCqmrVbe+2HQQvosqc45vkDI4k/wl4+NOco4Mgm3fh6v9vgvwtU
	 XFbJSPDGmUMiH/XszVRKdLozakoC+gNG3CHzXGeueFjIiB6ukY634KyairF2nd50hM0iI
	 nxZWGCjGkSOpCgliMvXgNlg4bA6qS1f+/DeupyFNtntUgtSPzzKPoAzS6G3Brt9SWUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024234;
	bh=uRgB0x8qWqshAU3WPvpe7OYadv5/qHOm3XHQr2DzmSI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aNb00ee8AOHgf9SXQN7ZWeCscR4a6T1b2FtOKUzRvoQb+rIllwiVja6rGAu/K/dok
	 4N/ZPVX/8B3GXz+lXlgrYr0R4HX/+nm7g3mV/MSMsv3lkIVnluBU2xICy0i6W9NP8f
	 nYSGjkFeldxCVnYhCozYPtHALWjNqaFF+kTC9bfIN2GBQFguu+04stCVlLiFCZ8C32
	 wN0W10DuJQE5e68tevm+h1+m1gnwxzn/k5x6SwOkrkjc7VcBv7mqAJ4eTue70kfYju
	 VsK9yG8Q4W1Fn4NjVS32o0ZaM0O4mVO0RuUg/1v0frOixAS7Kot4XWqnOoPcVnwV/Z
	 d+6UuOXYDIviw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58D7E60B02;
	Wed, 23 Dec 2026 11:10:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CCE475
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3E9AD80EBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OP2r1ScaJ-UT for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E27680AF1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=F5A3uHX+
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5E27680AF1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEix6GCc6VShgKEixiMGA; Wed, 23 Dec 2026 12:10:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024224; bh=6ot10DGVE6NDuWVPLPqXGR4e0XVPWbTgoOnEHk9Na2s=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=F5A3uHX+CEgqcK6KS136hz6g/aqKWucc79deUi9zMuWHfuypEVskm63IVrEktQAgM
 4xGf2+ONZ1u6y/czK0hYltauy9cK7fNwwfhMyM/dbea1lRDtlvOsgw1MJGdQqcRA+B
 Di6yx25HnrTzlcIgvwooM1creRC6n9wX1yyFzKIM2OLh1WDjRYzkT7QG0T6HqRX5LQ
 xUBafQwvn/6E+zJOgKAwxBnJDicopwLX1SD10Xv5QySmOtJwdt+zGbNdJEH1nkfeV8
 c6LcTFbtcw42jPnU0Qf0QH8CxAFYoleZ7+AnLTIGhV/Nw8JZDa2Z2lL0DIhmu1Z25L
 nGMI3F0yNrcQQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:24 +0100
Message-ID: <20261223111024.1765875-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-14-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-14-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAQ+Srmi8vdzQ0jyjk/f0A/vytrF0MdOas8f0kqdvwQmlKRoA4obIaDFqtR8HrqfmJsO66qRuFgj92WrVdTzZf/HmsovvcxDIWNe6Z7BrzADocmnN694
 b0IoxZi94jAXvRWf2XqeDCCFRfkl+bcNpDnzFuuUzQbpEnKWxHBQVNeGvTEvW1WTqu8U3TlPlynZhYyc4nDVjOK/hA4ZZZj7DyKrtzKkgGLQrtlYldZ8DpV/
 331dx9rJw216SzGU41pmr0UUY12WMs/B5CzJbMIeOfNuE76D528l6ydfplQ5/SkmNXzu89SfO/RFYgppKo7fJA==
Subject: Re: [Buildroot] [RFC PATCH 13/14] package/flex: add vulnerability
 details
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

Hi Thomas,

> +FLEX_CVE-2019-6293_STATUS = not-affected-vulnerable-code-not-present
> +FLEX_CVE-2019-6293_DETAIL = bug does not cause stack overflows in the generated code and has been noted upstream as a bug in the code generator

Could you mention that FLEX_CONF_OPTS includes --disable-program for the
target? That explains directly why the generator is absent from the
target package. The host variant builds the generator, so it is worth
keeping the scope explicit.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
