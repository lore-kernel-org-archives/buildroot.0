Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24DF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X4Re2JM5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XBBvxS77
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8FB8240C7A;
	Thu, 24 Dec 2026 07:42:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pv-rzhx6bx9f; Thu, 24 Dec 2026 07:42:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A82AB40C45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098148;
	b=pZwzCx2RNEb7SQ7xdNThoPhK+QYOSRFqJAwldjlYAlwk1JLMUAYnJqVNkNNXKWDZ2ctW
	 NDSofEod+jVWjJEKkPK2HBzku/EsPMV7YvqyaeS8qey6xg+VQkKxeqyHHWCHl8BICbsqz
	 MZsFikwxQ/8pcoirDWjFmQT2T8STitSiYDPRhfAycIlnd8N7kxN5AJKek8sgUKlvmIue5
	 WepTs3z1rpTuzwEujp/uuT0y2El2nnqm9apQnJfmKdwOtgxBhnmbHtSs3hBCAkElXve8U
	 fqDdTlSEap6CgaaNOwZKzrcfUUKCEwC+/1pUXV4IXG2jB5vsO4YnWNNEGVAcwkNy5zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ap0eUUQX4UOFEPmAJDqxCTR1ZesuYQq+kJCi3O5XNJ4=;
	b=Mzm4jgV4ah7wduJvru2QcIdr+xhIsi/rEdvq/OzLD9ZHhu1BzOgmXHqvT21U8LQb7B13
	 R/exPxLDVWrKjKZ7qWB1dQtkzi+xCMcSGf787ztD7uFMWSRVSsBMP6/bpuIFZ9gXMBYhG
	 SVSpIo/AjTCDuMymAnGVuSN0oPMbJkADKfPaqzEqpR6Sowg6Nuk+kVElL4aZUenLqPQQF
	 tvdegsPHjKVwxES70+HUj+t0Lxvb8kXAfGyy6CvjkBPKVnzLjQwZPOTUEoL4Nst92NMXR
	 B0O6SI8ZWm1tgBs9SnlyNkBKi1LkihNC5S8pdHOio32lZ7dCYx4+awd7RoKYBqNlLkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098148;
	bh=Ap0eUUQX4UOFEPmAJDqxCTR1ZesuYQq+kJCi3O5XNJ4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X4Re2JM5ytJIKotvoVYOA9f4OZWGS0e92M5n7gdJ/OWUJ4mOS/gGdLJNU/f2GfnVj
	 75ieq1kvww4YYEDaAjAqZMTSfhLssSherp11oWAOeXzsXgdFfsncB92Qo9H7hD/cRT
	 TWL7B+3peZ/RQQ27gH5C03opd/LkUjtUQRnCRSOD2/DzLRJcdNRKiO3uTWDwBg0617
	 xbYdwZNIZf7UzkLDcV+IkprJdZuK/dl85GHkEhEStj0e7iILnSHR1qto3TP7ziiaHJ
	 4xyY0O7pfruJntp7xIo4fmqAWJh/6vbU5ZynDjPu6N9/sjE+yftaNGI1VO9b6AYF0m
	 pCspCgK+AeBvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A82AB40C45;
	Thu, 24 Dec 2026 07:42:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0312CD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8E148096A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OQ2UVafHcDTs for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1C864809C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XBBvxS77
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1C864809C2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:24 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSyxJ2D1iOfWgdSyx6jbh; Thu, 24 Dec 2026 08:42:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098144; bh=zRvHhJM91kUmtNfYPkttwjsC0K0bCfebFt6lW0ykRTs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XBBvxS77hCHAx3f6vnrJ3j8bSYTztnwp3vgUTI8xT0we77VBXLp40lkIM6uDnm4Aj
 JW1jFY0gxBUSE6qjJt+wiikpeCwiWPvUP+VQ1UtqhuuRIcA/30caEgy5v9HZ+TzR7b
 dH5We/pCFjdnUFdrZ6tEoBEj+BrbHpOZUh8lCBzeiZi9ZVtEHb4Ymfk6QVYO7EzeDf
 nSjEmHNabXpLtIVNKPuqCipnzI6ZaUbKKqQaKg+BPzEXLyKCm8oyXPXc2tpReZUg14
 CdY9dX5ZsG739UdLtz+fRLN8beud3M/pA5YR8FMliNGE3IqgXbDZutLlLcBkz+t7P0
 RWSVWHCeEO+KQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Colin Foster <colin.foster@in-advantage.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240103002810.1055951-3-colin.foster@in-advantage.com>
References: <20240103002810.1055951-1-colin.foster@in-advantage.com>
 <20240103002810.1055951-3-colin.foster@in-advantage.com>
Message-ID: <179809814470.598798.4086402039667092699@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGx7KWoSt7EynqiNRwzyvtgivsA4cs10e87Y91JvPxkIs1h7wtt8NEhBdCD6ZifCYdjcksIt4lpBwwlsjmGSD6Oc8R7+G2jGED2cmj4nzEo7nWYaztAJ
 6GRCJ/cACM80i8exNGalgO3iD4ptemNOHT2mESLbw+UyUXpBzJbJ8dxSGcN64PK7+HjG4aLq4PsFviYXy0ZoP8PXHolA8Gu1eQI7ea/hXA6IvrsQcU2uPm0R
 kRixYldYZ5jrInsEObZkl+ZI7v4vCDyf4jco8G7LUa54RWA1Ah1z4n1whnnAlSup
Subject: Re: [Buildroot] [RFC v2 2/3] support/testing/run-tests: run tests
 from temp directory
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Colin,

> +    temp_dir = tempfile.TemporaryDirectory()
> +    shutil.copytree(script_dir, temp_dir.name, dirs_exist_ok=True)
> +    test_dir = temp_dir.name

With no external tests, the copied tree and master produced identical
lists of 854 tests. Could you keep the original directory in this case
and create a temporary tree only when there are external tests to merge?

> +        shutil.rmtree(temp_dir.name)

TemporaryDirectory already owns cleanup. A with block around both the
copy and discovery would cover copy failures too, and avoid removing the
same directory twice.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
