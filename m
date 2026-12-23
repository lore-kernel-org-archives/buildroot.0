Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17464606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NWIu0au+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C8nbwGHu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8E8360AB7;
	Wed, 23 Dec 2026 08:55:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A5BzA-xHpoDB; Wed, 23 Dec 2026 08:55:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1A93560ABC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016137;
	b=pLEz4gKZLOaT50ASqiBKEzw2CuPHIjfGRJYJV44OlOBtkcGVoUXNaHIQ7O4NaEYLRRW9
	 E4dri1GcIxZw7TofA/vbAsz6xGuaceBVKNXYhxsZXbJAjNjiuyuMdP35z9y36XnJfJTrd
	 Mc8v5lmhUYoufs5h3tCmRYGK9M/NoHzb78gNnQhvor0FYZ2WPMl1VPkjxwOq+QfVI+En+
	 8BdQa5JDWEC8GoUXciXlZkOBB6j3emBPmVsWyRkpmwZVIbotRpx3Unx/EOfMQOVO4wgir
	 9oTljd34uMi2A6vSGhPBiy6V3DRpGE7chmFpxyOIeZF18TLo4zQxifHezGnHWg6XDuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016137;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZnvR0aaxB/fCs1jWD/68TLfRDIlNSSwRHwNa3c89gc8=;
	b=NGX6mF6znhfAJ8f1630IUWu8ckfgqfaYUVkytEff4AuhIP8aNOI5ohZDFERVUHpcKMe7
	 1lM36z5/AMMRKBJRVYn6t4N5jY1i6BjxkEDzm6xOmxRjcnYpf3HNbZWvp7oT1u2JDRs4Q
	 TIQt2/gsSGbT//lR8e7SwN0t+8yRnxo5mzb9JL28cFDOfhgicbc7yPlf6McvriV7W8XVu
	 Bo1ZBevmkg78FkXp+i3BG+RdcC3kE/c0/7vONHy0W8xGQ6FhUIIEdzlZFHmvhCrpvsvfV
	 w+Eo9nuQbvF80R54EVQWSrfH5oBHnGrlZW40M5xTpQaxJOxWTG6YN0KUge0A5cr10QQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016137;
	bh=ZnvR0aaxB/fCs1jWD/68TLfRDIlNSSwRHwNa3c89gc8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NWIu0au+m1G37INygS2ccr6SlwsO7U5O7W6fujzbd6hdbM+WyydF8egRSL/N8FbI3
	 6qP4Eyr1iyfQVNrn7a5d0PCFUGiF45OlrbQZKSXKOXavkkr/9n58CWGNxudF2ffHPV
	 PhW6zHIq72xT2z/G0NwIsMzxz6oaJykXstSoxjXG9e1AcWDAqATuN1ydRHZPIePkuJ
	 NsEMZJVksKUx08uT1UZR1rKHiDcq6VvBLD2NCHevCeVBwJ89tPUfGOksL7nmmbPmWp
	 NhrGzninG/mmIxa1PSuJkBqsXD/HQEgYr72MYF7yXXWKwv5ipuL4l5Cto73l21tL1X
	 f4o2UkAIn+V+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1A93560ABC;
	Wed, 23 Dec 2026 08:55:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B38E22B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0D14C80E7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ckM4kXTyVxcf for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 020B180A84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=C8nbwGHu
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 020B180A84
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI89xQxB6V5J9gI89xCiWB; Wed, 23 Dec 2026 09:55:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016129; bh=YKzdRhlXsDcYhhtzPUp4HRv3LvvfCJH+xrzrug21D9c=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=C8nbwGHuKbEdLQaDmQYhPWjagLI2Ao7HeYw3jewLsoc/bpL4dy0CZp5MprsAk1vjb
 GEgOQlVCrMq5OkWlxNm7mx399f1YKxy3RQ8GgYSgu2Oc3RlpJWvIMxwnzbjJI+atOx
 uujIDmXxUDq+zp253UTfoqiw7QHn08nsS0fI2ke3VjnQ/24oqI8w2vmRmgCalEenma
 jICRCEEuamDC069HqjAIwyrQZeuqyKL12GA2TcvmMvYZu7NprM9gqqiPRATn8nEaLF
 RG4cqZ3Th9ie3c3CPTcQy6p4q4C2l2+Ytey/ip87rmUBkeKuKhgkLZuRREZPWSIZmu
 bLYNSJRxuNpNA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: and@gmx.li
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:29 +0100
Message-ID: <179801602234.3730859.10238093149912774730@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260531184931.27838-1-and@gmx.li>
References: <20260531184931.27838-1-and@gmx.li>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG7rVH+3DHCF98WMTyaWZEvjDD+IjASOV627ptYr9xUU5ITnTBqQwz9Apxy7gBsW0KVr6iP2pznGwFHlYApNftUQMHU3LfxE7r0To4CYhvLTOLBvH5ko
 J4uVlcjOcJwVh8taQLra4GuYGsDy3ZvcUUSSRED6yU3f5oBdiOKUHvQVX+4mUeRk7SfdlBONULV0/GNyKKa4bSr+2iLlh6JCAug030eUKyk4lUGP0VmDCCdD
 D7KnnjWzWqzRtmj9Wcii8g==
Subject: Re: [Buildroot] [PATCH/next v3 1/1] package/cryptsetup: add argon2
 implementation choice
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

Hi Andreas,

> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_SSE
> +	bool "internal reference/SSE implementation (slower)"

This prompt is visible on non-x86 targets too. In cryptsetup 2.8.9,
configure.ac probes emmintrin.h and switches the SSE option off if the
link test fails. Could you gate this choice on BR2_X86_CPU_HAS_SSE2 so
the menu reflects what will be built?

> +	default BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
> +	help
> +	  Use cryptsetup internal reference implementation to save space on embedded systems.

I confirmed that olddefconfig kept the system library as the default on
x86-64 musl. Please wrap the help line flagged by check-package and
describe the available implementations without assuming a performance
ordering.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
