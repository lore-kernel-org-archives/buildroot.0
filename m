Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC49606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RSWA0xfQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VHx7f9RK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEB3780FFA;
	Wed, 23 Dec 2026 14:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7KMIJeAIuUGS; Wed, 23 Dec 2026 14:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58B1B80F90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035012;
	b=CzdYXkc8+DmhfyTCp+82FR+pRQXO5QF1UfMlyOpjnuxZ2S3t1lrsRxER1eohg4SMoYJh
	 lm4d3oi6W78npU/abzQiivW7LCT0qjPsXvv7+GyeGslG7iSYxMoK2SCyD79VPvJhhuJRn
	 FiFmHixQwj+Mkb9zSqCPXiIYtkl4hXeCQlYzbDNRMp37C38MpdCHiuE5TBKw5aVaRGFe2
	 PfomR2L4bBLrzfRbKObtjh5vq50h/tRUWHj02MZaYRR7um2Psb39b11wljSzQVWlsbigL
	 Oo7/5AdYmhFxvo5rkn3j+FIGY6X1fqsXrdFOm73tr0lC9pi67f5bglsthbMQ4u3yQdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fGY1qPIDuwJID0VuZnchsd30AZxm5CTx3xq3P7e7Wo0=;
	b=C9g1f5Md7KX2wE+K49yj1scpvj34itfqjJSooUkWCsAC94Rq0gxRBplWF22v9xBbHicU
	 7D3ix4zm9bhsBE0fAQ3Witd6hg6LS02eqgrEyTZQVy3blg1Veh86kg3f4fADMKkIFy+2B
	 qOe4uP60CbE2QMhbhdLeDCZlv9AadmtrmxojydmpZ27hdm7O4OnHRwiF/kc5jgRx74m9j
	 sUAaD8Lz4ePjsyNzRO5a0H4Q17NOUYRmEYc9kTswKaGp1ASqT+223AvJlDSMAykS6L5R4
	 ad3Z6w+lgFGxFBINwYfbhUmyqQHpcjC3KKthPTYMJFNqj+lFM7a298TKiyCOfv7+z8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035012;
	bh=fGY1qPIDuwJID0VuZnchsd30AZxm5CTx3xq3P7e7Wo0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RSWA0xfQnBRHWOFpAuCZGMPD5kP5o3a5I6UF+utn8aa2K6MSXwAoOWvrToyDDCLnj
	 gDwu23bGxiGTMYYSchP//72MRjQTIxtCI663pdoieDgr02VWkuiRsOhKxe8FpdKTYF
	 nRIBsv4KpGBoUTV0g+NKeEyyI0POSunsAxExyr727RRKYOByjgGImd0/NidtOD/2JM
	 LbuedO7APZpfl2+HdL77xhIwBBweZ+sNP/kbZckhZ24k5BHllI+MDOKsxlOu8Eune1
	 p3cybS30qfugaCuK4kYHS1lanCaTMJzMmWpdFulcxARfjSwYwG2Coh8nUrktIfnqH7
	 XxMbvhwHFs5bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58B1B80F90;
	Wed, 23 Dec 2026 14:10:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E341B3C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D44B7403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkiqitJIVN2M for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AB3B340198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=VHx7f9RK
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB3B340198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2ZxWjdaV5J9gN2ZxGk61; Wed, 23 Dec 2026 15:10:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035003; bh=odVzOLe9sy8NBKNYiBN6RpcIBtOwC/9W8ARu+07rCLE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=VHx7f9RKonnPDuitsqCM2d0QuQW2A20UYMgo3HVx9Fa9XILKlczgJOGqW24YxjDZa
 XlnvQHWURViDr3fKlUO6jpku1YoxQDtDwz7dhUNTbdHDIZqGeH5u4Wv2p7sR1NxZEB
 ZEoARb/rDNPKVbskyH3mEWSL78qfS8EY7HTxliChcAxq/E84K0sAFfISZOD1ZUND78
 W+XTcJ5tJkDs7nnrpPJmcv17FF8uCJAsYalB4yjbS6/YUinM9QFM6nXNllwS0lhH4J
 8sLpQQEPMlFw/TjIQ5KCaJrc/3nnLo6p+UvbaEIRHsGMP3nYLmk23E8zSSbP1ykvu5
 EM8AfmfO5A/Aw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, Bagas Sanjaya <bagasdotme@gmail.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>
Date: Wed, 23 Dec 2026 15:10:03 +0100
Message-ID: <20261223141003.3535819-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260810155000.3774763-1-chakrabortyshubham66@gmail.com>
References: <20260514164448.92054-1-chakrabortyshubham66@gmail.com>
 <20260810155000.3774763-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCaAiC5OWsYXiTpl4qB50RWOX5eu1jAxn8b5n4+Kz8t/piWHsDxNZIjGZ458rEOuSZIvNPiDIkfsFPFWYV/SSKdx5NewmyN2iqIX8+nW/z8E02/sO4Ks
 lKDMvawYNDT/tDmmJPwe3MvEcJjMEbe+ZCr0Fwg4NsbTVZASN5v/MaGUerEvYNKCpnBB0qAjrBb0GbPaNRdqvJ0+IsaIFuBTyN//0Nw/9gSD/IMfaR0XHV0X
 v+A/SsUTGjiqcbbYPCvdy8DI53CeQLowdp4mQHLEGwviuOo63nOd1cZhtcKm2h3mB1F+jBhXA5gWw9V4nd8mTfXXHTla31rT+k9DU6wc7ZI=
Subject: Re: [Buildroot] [PATCH v2] package/git: switch to meson build system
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

Hi Shubham,

> +$(eval $(meson-package))

I built Git 2.54.1 for x86-64 glibc and verified that git was installed
in the target. I also checked that the Meson probe uses
has_header_symbol() for getrandom in sys/random.h. My build used a
current toolchain, so I did not reproduce the glibc 2.24 case.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
