Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2CE606A33A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ahhXPyXh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eNgcFDdp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA2D340B38;
	Wed, 23 Dec 2026 08:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xDeo9qpYuxay; Wed, 23 Dec 2026 08:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EED1F40B07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016090;
	b=i/pHjnHHUC/IraLDNuvs1yeXdu62x3pENU93hl5HI8hOkGt2iVWKsnBfT4BNzHTMWCz1
	 HZhu/7f8Q4XhtHCpEvTYYefcXzr+m5w5QDTaURhFotxxCQvrFaisUcepmuzeyeRr4Q4F1
	 0kA6umc5np8ooFyBJM7Ws9lVSfNA6KLWr9ChWCKf7ATJxgAEc9utXKHj7OqHz5sOg8YyE
	 6Djs9WoKICBeZx8ucRnrG1AFmmD6hIN6lEF+UgQC1jVkxvhLet3kwtRGQ4/rnNrIq3/lR
	 RdlAJfIUf4FdSUrusD7EBxCvxLgEookADCYu8ZfogERgVsZMtrPe7blXgJ8um20KRLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uLFb3HsWgR6xQVR2+HjeVHtGTYWEyov8Q0TsfLsb5ok=;
	b=Mc6Enm3luOgmXHoz4FqCo7szTeob4hlSf6STMwx2KGLTJg4DSbQZHxXAF4bp5LY5OzBI
	 VLb5JidRMHd5AdeFuRskoSNSEre1QDZEL7fb8tueNdvirG+ORhIc4LjAjK4369KB2x83b
	 7Fixs9IDjxP8EWqcEWJY6F5hrJlTWHnVrNPBW5/OXENOgUmLWdn34icAwEqVeD+Nw+wyn
	 +Y0w+txZmql2dZCiyHJQB1Ujw41Wi9p99nZRe5kifGHr6ufOYJe0YeXGLgb5AdIHI9Bcm
	 1roAIIdyqAWHh3zL/0w9vGOQsrr80ZLBQ4zIif7LCYngQ0/zzD0Vbkh4ixMDTg0LfZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016090;
	bh=uLFb3HsWgR6xQVR2+HjeVHtGTYWEyov8Q0TsfLsb5ok=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ahhXPyXhiBBG8yP3/skYZFqDPfO7054yPhvWGcB6xnXzlTXRF6xshwZTrfB8XZSUx
	 I/2ZmuOh75wrIYWp95brpUOMOdKWrF+yS3B8X/XoT6IRSyJvFmI4cxHkaX4sPClQRj
	 58TMDdi0fZZb6IU/L3nxh1BAePIPTAZaP2KBBpTCBW/SbspwT2/mff7lU7FY2ajx9D
	 qJulWVuOb8PcbuJt5akuvS6j4hHHaxqllzUF+WizVA6URvmH2gJ5RhpyZxf9oUAk/w
	 I5n2TZP5EWo2d1Kpx5jqWXGXrOG9WXxym06nK80pd7DeZwsNlKmg0/EdD4Y/YttiHk
	 EwdXAAoPkfwAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EED1F40B07;
	Wed, 23 Dec 2026 08:54:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6786422B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 145FB80EBE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c-P9F5KabRZr for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3600580E7C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eNgcFDdp
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3600580E7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7Px4WIp6VShgI7Pxh7v1; Wed, 23 Dec 2026 09:54:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016084; bh=y31kBvKKgyHJmIe5qXQVOPMcbseWefLaLXjkaogpt0g=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eNgcFDdpB6YKPd2H+t8vUY0vLb6+K+DnMt4ouaCymdzI0kqvr9CdZuTH5yHjmZ8fY
 hwkgDhu0Hu9gF+lrwe9KCv+Ldi7jwrqnVVUlggVW4y71GnN6TDCpqxLJBBN10LdfAN
 eTJqnlkN5A+MzYk7PgRAgP3X4KhXNg5gPtTgqIQ4M8leNfCv0Pf0Y3j8021uBNeiwk
 n7nxSt89btr6q5tYbph/i40du8JU2hY80jq0izY67UqOKEdJWfuzprNcjJJ+6b2r66
 Vt9vo5qn4FRt3mlnOYAJxR8kYsa3cQDqEFDYWKneh7DHEL4zYSb/dJVPjX261h+DhW
 xCFNFIUabUxIA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: james.hilliard1@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:43 +0100
Message-ID: <179801602179.3730859.12934304776394887009@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260519203941.739485-1-james.hilliard1@gmail.com>
References: <20260519203941.739485-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJZepIjjnbhld6ZAUtIw0Plm44MkfaQGL3/TeKpRWoBwGDBEVjJSE15WTjMQUmQH3oJ9dHw42eaHXuEWKDK7GNwLZE/CI/Gi3/0VuZkaPZwWV38KJ6Ud
 bM2D/7hB6tAFvtRKco0AeV4alEeaj7ch11rTbkJS9CuO9FKrr5pkiMYnnjLRquzWuUe+TjYyjYiA5+mnA3MiEVr/YqFwiJfH77H/gBmdDouz8XFK+dfISQPy
 WEXZs1ii+ayxZAwybn6o/fYgatSq++qvqJDrRXPfnw8=
Subject: Re: [Buildroot] [PATCH 1/1] scripts/autobuild-run: make
 multiprocessing target picklable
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

Hi James,

> +def run_builder_instance(**kwargs):
> +    builder = Builder(**kwargs)
> +    builder.run_instance()

I applied this and the branch option patch to buildroot-test 8b01f37.
With Python 3.13.5 I explicitly selected forkserver and spawn. The old
bound method failed to pickle the TextIOWrapper with both. With your
change both workers started and wrote to their instance logs. I stubbed
run_instance to isolate process startup.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
