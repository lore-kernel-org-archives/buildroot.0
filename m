Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0E8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hmH1TygK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L/kgaZ4R
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B84F380A88;
	Sat, 26 Dec 2026 14:07:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uql6kKEBZ3Hh; Sat, 26 Dec 2026 14:07:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EDF408085F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294020;
	b=UedVxxbxD7SnGJqj+2p5u5VbV1m9AZsqmSC1onoCdytrOY1eugAyDFkyTS1qKENI6Xu3
	 UezQNlka+mUZCY4BhCWraXZFL6wm2dbJ1SHLcXt4jwab5zROYHDBT4F6GKXhqSWiD6p8G
	 ELXT3sJO4gOScjEjmyIVK4t3qwcsMjTiye0TUYflu9wvUDrCueNViNuDPR+gYxu6Vc8Kc
	 7FdqDkElBKu/Kw8yaCE7XUJ/C3nWuip7upTU4BYX+hEFHoAizvN+409GhCcYYrdHfrDXK
	 1gRPdvc714W3XAhIoCMazWTXsZXyj+V78s4R0ICxkE11wW96n2Hl8HqMUw7PvH3Dm4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9zhWSxq/56xhg+k6PytfOwn005nK9vXTTs4PPqnuPfU=;
	b=lJFKlIy4l+4G3Mj6fXOzDy4/ccg+lgrv/FXkpqZvLWbHyKLTSZl9/bZ8ein/v2+RA2yr
	 RJs3DoTp+ok+XKBExXUz7GAAF/54yngfOEH75PIz3wzA4IKxCVvdaahmp651gT1zbroIv
	 mt+KL9a33ONnizyNmiUAbWmQ79bwa2IHz4iGquAF97/sR5jChhsK2UDd0kuPbE3vhASP6
	 tiN0+1EA3lztPHKtxBfr7ypJG2bfLnVggwaaVaxKCDLf2QfuNG0PzMPNK7qslFAqPhYk4
	 GzMAMUDuCOxyM25HNhTPBis035p5Jfg80GOCuKWI8Ja0V20cUMPfHG3lVuBgscro89A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="L/kgaZ4R";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294020;
	bh=9zhWSxq/56xhg+k6PytfOwn005nK9vXTTs4PPqnuPfU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hmH1TygKoUDTThs97Ypi7wjaK/DBlhnp7Y/3WtZt2RhUlmppZdIO8agYYlgFtyYq8
	 cyvmEBEK+sce+uHMKLJJ4KMzTT06PDDrnBznO1DIbSbyoqpkh1yNJ3MtUC5VA57T3m
	 Q1Z3W+mmHaQTOaBXp3M0DkqVO6aPA+h3EtHjohkOWPKGg97z3HwtIpP8r9960eol0r
	 2dQ4wBicu5/TyMlmXcbaaQcR1WO7nQDVeyAMkaUa6TzAVjypr5aqrwPUxKzjUqP/rt
	 JhY+3bWI6pzSNJ1bIKDCYnO21lHQDTZaFzQUZiDUspIX6lLMCk2kA7GLkGxzpgqIGC
	 wt/rdDUnMpzzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDF408085F;
	Sat, 26 Dec 2026 14:06:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AF1E2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 50BBB808BB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ULMbbZgjNoLf for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7184F807E0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L/kgaZ4R
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7184F807E0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQ9x7Wvact6mhSQCxIJb0; Sat, 26 Dec 2026 15:06:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294016; bh=HFErgALZ6N4QBJuWLPXIFqIoiGf5XnmRbNB+6mNlF5k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=L/kgaZ4RUioUzql1HPvSuHd7e8ZywnvH86/zSc4cgekYLL1cO5rTWdCw5zoRJV0Bw
 YGijmqDPe9cJvqHQCFdyOKyv61CZJkB3bNCL1WFwtKqHBln6cQtBSa10710XTMCSzx
 Lyh4L2XYx9MaiImucPPP/SQDVabyDIeRnoN5GKB2wVXqXDNua+sLciuxeMCdILVvc2
 yKjjvqn+VOPFR0r//sNgqEf7ilzXEHGcmbF+14OU4r4qFAvUPenCZfID2bx7RXWyNG
 PO6b1Rr5EVmF40zhatpgMCN7CatV4zYE5rdbujuOkuCTMXResmVIkhX7AMBj+gZH2M
 pyLVtBq3QjJ6w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-21-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-21-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:56 +0100
Message-ID: <179829401605.3112765.16039548282849938632@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHfUtHvhaCj/5U7L93S7cjSKeq4qcczNSdbqeW+m69GUy1jhaZk5xf8XgQeQp9e+nGMUFZO65puj2aVyPIQ5hJk2mf0Emoy6JViV8KBF+Sx5lTOVrqNc
 Iz3TrFh2Hx1ybcIqL2BDTenXWCBdQkgiUDVEsFEgPsEumsQ8KMPO7Yal8haUaHbWgs5/A1jokIK5qq2twhp3dcRri1O3xiJAvXiED+0AAPnz6Z1c7eScwwOa
 8IeIv/FHeINgt6IFvyEK6oh9fgFrt3bkL8yGprYU3EvZgnMzg0W4jXXVir51XiwA
Subject: Re: [Buildroot] [PATCH v2 20/23] linux: support custom logo and
 devicetree files in out-of-tree builds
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

> +rm -rf "${dst}"

The helper checks whether the trees overlap, but accepts an unrelated
existing directory. I passed it a separate temporary directory
containing a marker and the marker disappeared. The nested destination
was rejected correctly. Could the caller create a private directory and
the helper refuse an existing destination unless it can identify a
previous shadow? Replacing a nested board.dts in a fresh shadow kept the
original intact.

On 21/23 (package/linux-tools: support an out-of-tree kernel build)

> +LINUX_TOOLS_KSRC = $(LINUX_SRCDIR)/tools

I built the GPIO tools with Linux 6.6.166 on x86-64. The objects were
under build/linux-tools/linux/tools/gpio and the source tools/gpio
directory had no .o files. lsgpio, gpio-hammer, gpio-event-mon and
gpio-watch were installed. I haven't exercised a GPIO device or the
other tool families.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
