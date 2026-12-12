Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6005606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 01:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jRs++dhd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 926CD8122C;
	Sat, 12 Dec 2026 01:38:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cqtoq2_pb_FI; Sat, 12 Dec 2026 01:38:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D3138125F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797039526;
	b=NUtAtV9C6YXxehO8OKjTcK/6DS9RJ1v9ham76HBZH2tYaXfSRwQ0HIdB617lG+VjXMz7
	 hdidwhvwXI0qF9X/SnUnL6gd9bCPkkG/x+i1czfoiyNQpoxY7WB+NwUwgTzXvTWgUTZqi
	 yFf7md3sLcxnknqKKQHVPgIq/hjykt++aBVNHRt4SuM8qGtBbZv7WaqqSMz9nABlb07/Z
	 YStBVjet/labDTjXwe4ihEqpFtx0ZPowJu6X1Q4PWEOu1vhv5GwvEnObKsWhK8tQ5QUyW
	 E2smnz7bSwDWVsH6MfOxLkJ6qee6WJuKT2SgxKVxKH/TY+8+pNcYlXIKE5yE/FZiJaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=077Jq4h42zg1EPjE2UuN/FbAEUVMqUvhEKeW4uV4qgw=;
	b=DsE+wf+C8eCYhVQM0/SyedPyE1cSUc8ap0p5IKrBpFT+JACqNsYlmBw41pMLlT/s/qQF
	 6CAdgfTg2rUNIqy0bsRXF4BjocLvw4Oe+2soV6CnTB6vUYpyvTMyBS5EcvfekLO58Bbj8
	 TSnOtMpp4SMMTKseh5AEAl4yVZm4nneks1D9GrURjShFCzQF27A2VByYpj/YgWOQtaipE
	 fKnIXwWcDmL6kpGb8BCfACSuPV+73qmJ5i1CX9xgiSIdc6V29YkZzgo7bM60SBqWEbMJs
	 1LYDL+QwjvMBCy89E+nPe0AsY6BkdFPvlnHUryB/YBMShFKaJ1wqmThcSJ5OZBYjKYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797039526;
	bh=077Jq4h42zg1EPjE2UuN/FbAEUVMqUvhEKeW4uV4qgw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jRs++dhdjTG1VDIwPyBaD4g+EfIPpj0/FzPkQOuyhXCQDZi340/xKS0af5QjBV+ky
	 RGiweXIxV0h84o3lPNbrHGS58TBRqsMarJAjp3ZjibkM6iSneaXSf9hcrE/YjJHmWs
	 J7GmyfDLdTytqOvnO+uxbF098AUExQfM9lfux5dXEDh49diXIA9cCL5nOXdyLn3irY
	 jEAbVL1OVJoqjUfDnFSmpxZp69uk+heZzMYWtetz4Ns44PkCwQEj5kIG5d/vVpPIIu
	 KhiKEH9LZd+da95l7uWtlFmPCjFhdrRM0twqiir06wY/sDULftubw2KYR0ax4i1pJa
	 Iu/CHwnKxSmiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D3138125F;
	Sat, 12 Dec 2026 01:38:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2406D750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 01:38:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0690340139
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 01:38:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nmtFXrdXsl-o for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 01:38:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F0F194007C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F0F194007C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 01:38:42 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D989D2C823AF;
 Sat, 12 Dec 2026 02:38:40 +0100 (CET)
Message-ID: <dcd7173e-4749-4424-bced-21e28d6d5945@bubu1.eu>
Date: Sat, 12 Dec 2026 02:38:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
References: <20261211120222.207691-1-ps.report@gmx.net>
Content-Language: en-US
In-Reply-To: <20261211120222.207691-1-ps.report@gmx.net>
Subject: Re: [Buildroot] [PATCH v5] package/libressl: bump version to 4.4.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On 12/11/26 13:02, Peter Seiderer via buildroot wrote:
> - bump version to 4.4.1 (for details see [1] and [2])
> 
> - enable 'ENABLE_ASM=OFF' for aarch64, fixes (for some combinations of
>    gcc/binutils/target-cpu):

 From what I could understand this breaks on binutils <=2.30, so for 
toolchains older than about 9 years at this point.

I don't think it's a good idea to unconditionally disable the aarch64 
libressl asm code because of ancient toolchains.

We have no good way of depending on a specific binutils version though, 
so that's annoying. We disable asm only on gcc <7. That would exclude 
the old test-pkg toolchain and roughly approximate the binutils version 
this starts working with. Then add a comment explaining this hack.

Alternatively convince upstream that they should include a capability 
test of the assembler before trying to use it. Not sure if they care 
about old toolchains enough to do that.

I don't have a better idea.

>    bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:105: Error: unknown architectural extension `sha2'
>    bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:156: Error: selected processor does not support `sha1c q18,s19,v28.4s'
> 
> - add stack protector 'ENABLE_HARDENING=OFF' flag, fixes
>    "undefined reference to `__stack_chk_fail_local'"
> 
> [1] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.0-relnotes.txt
> [2] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.1-relnotes.txt
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
