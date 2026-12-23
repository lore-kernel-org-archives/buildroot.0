Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2A7606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hOkw1nA1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=X/x6kYNN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5B9840A80;
	Wed, 23 Dec 2026 14:10:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0cnhEfV-2Pjs; Wed, 23 Dec 2026 14:10:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E8E2F40B0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035031;
	b=kFbOQPn2pv0o4u7+e5OGK1iVrf7vILCJkDhMHO6yEM8YwAqV0ZtAh/uvz/oUhw+lBiDP
	 pW9qVR1KakKI3jMkBG7ykhB/TMq3M2/gNSuJH41bslHa/MmK7xOfdU+1DBrsXUXwBpQqW
	 mwvPk3/V7QNUN0zCljS5xodET0c86/YRqHW7iTNWDQXHdcs6Yy1hAfjw6R09gK0HBHpLz
	 yDk9xcNa0/YLTscI70hED3l1zZ8U7abXSUihp4zDWNgGSSmXPfs6ZM5hITx1AQLZQj3/p
	 njkHIaq+YJ5oS4jom/UJXdOu2bYKCKdkB8QJpMhsLKOxzxcQeE5mT9BqW2ecWBlBKiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pNjxlI/EeAj6tqLWbcAemr/5Mjn4M0Z9kOWrXcyuBm0=;
	b=Hwb6xoDRv8jMXgj0G7IZwhhbmwgAcDiP+cZO6u3D7iYCk//pBNb+POIwiUZqhKV0FIqc
	 eiv8KJbCfKsgH3Lx3H9tmLypN5w09txewZItP8aqCnN6Obmb/WJWrO4C//ryCFNtncpOE
	 bneV+60F3dhkMr18ys+FQlQKDwhKRkr2rBzOqwshd+PGPtX71ouuHq6lk5kttnbJ1zJMa
	 Z4vxNH4VErAwxJodC8qSMp8+6nhif5wr5Zt+PI+z4RTzf0NIP8QsVJtYdyPeddbiNIiBT
	 9Z+eQZ1ZNtBJsrlEiup3NwPMdDx64hXprHsKHvf7Hi/OcKDtdqnZrj38DFBYCNr7d2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="X/x6kYNN";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035031;
	bh=pNjxlI/EeAj6tqLWbcAemr/5Mjn4M0Z9kOWrXcyuBm0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hOkw1nA17rlxGZ6y57KNajfyb54HPpceylNvu5u/5sNnjWm9UeuRVauXY+I3jAtxL
	 E53qn+ZTQ+Fwnr8gdqccOJbzO3z6P0TRbt85vWUJozvR/z3qIvuVS5bsaU8Ei46eqJ
	 bTEOUySeYvc0rsEBmrqCxroQTpz1+z4BXIbGwzcQHn/au+x12EHFLrxcqRq3EA1n0z
	 wlLAxnSF923sUEGWz9LaCx3xSm2Bzes7XbB3vSbzHtShZ1QZi6A5aopotzBQgvM3pf
	 PWVgNykNoPk1zRpG26RsXOVhxEXjRtK8ksDxdANzLFiTBIMjORztALFvH7SkACcabD
	 5YH/h4dIcEs5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8E2F40B0F;
	Wed, 23 Dec 2026 14:10:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 82AC0330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8061140B0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2E9xYJkIV2Q5 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5C5BE40B0A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=X/x6kYNN
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C5BE40B0A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2vxWk45V5J9gN2vxGkLd; Wed, 23 Dec 2026 15:10:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035026; bh=/qY/Jnv3CNdk9IfUs4zuSt8zHswaPRCUcD39/rxsX/M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=X/x6kYNN4YPV8vY65+wazLCaiPBOdoaqrLhqvqGk5fFdXZx85yIOuofew9x+X3nrB
 EUi0BuAnyqKMG0Z3dTSrBKR+5YOY39fn8SiQTsZ0yDKTnD5qOU2/kTUhc20ehnCnCt
 abI4ImK89HG4rD4G0kS528eSoF5fnPYVZ4O2zBP8fof/os3agbgeT2a9BpwTHD0pMt
 2wdZLfvhc7K0j61PgEsd494RhpF6iZ7oeV03SIcJrjO6E5/uDF/tG1IJg/dX0MDx9S
 0IBsVWKMQVm4pakRA6yNTqjd2ri5veOQZ21JBnvAeWdE3S8bcqWzi+DpAPpNAp8Aer
 6zR2gb/O0IHGw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Christian Hitz <christian@klarinett.li>
Cc: buildroot@buildroot.org,
	Christian Hitz <christian.hitz@bbv.ch>
Date: Wed, 23 Dec 2026 15:10:25 +0100
Message-ID: <20261223141025.3536326-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260827124346.582739-1-christian@klarinett.li>
References: <20260827124346.582739-1-christian@klarinett.li>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJlVP1aL8Ck8AGXP03nFW8dzJru2Wdo0FDlkP50ziZNCTFvv42CnEHXbw4WmS1QDfqPXvjyzjjEWzJV7XWqphdCspOEJf11gwkb7CDHYUCYuLLx44PqX
 Gf+9q87NrhaQE0VEmq1EMGRBTmcyZRk97nlth+uwzRVqoyjYWakTIEaqGoD6zzBFp71KTmnORDz6wWa4wKn5Z1SDYSPVLzPQRavuPmSZFM/9uvAjf3dWN9P3
 sgjlUZc4nFPxd3dEPOefxwykR83G8kyY1UvMjfio6mD9TeUw4qMkZULmZwTeEp64
Subject: Re: [Buildroot] [PATCH] package/pkg-cmake: observe jobserver with
 top-level parallel build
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

Hi Christian,

> +$(2)_BUILD_JLEVEL ?= $(if $(BR2_PER_PACKAGE_DIRECTORIES),,-j$(PARALLEL_JOBS))

I tried a small Unix Makefiles project with GNU make 4.3 in the
reference container. With the recursive recipe prefix used by
pkg-generic.mk, cmake --build without -j ran the submake without a
jobserver warning.

Could you qualify the Ninja claim in the commit message? GNU make 4.3
supplies a pipe jobserver, whereas Ninja needs the FIFO jobserver for
this to work on POSIX. With per-package directories enabled, simply
omitting -j can still leave Ninja using its own parallelism. Please
describe which make and Ninja versions you tested. See
https://ninja-build.org/manual.html

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
