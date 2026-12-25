Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61373606A32C
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fZKioI8S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=epYpS2Sg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71D5A80DDA;
	Fri, 25 Dec 2026 11:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4SA_cSTMXsAc; Fri, 25 Dec 2026 11:08:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ADEC780E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798196890;
	b=ABQWOcqIgIFIbj59f8/jA6rNFEqrIfTGRkxUNO9VZF+RdP9F2owdM3KfgM/9CZj3lSeu
	 HVUC6vAcTxeup6uIhdf6i39pFGzERObnEpcznLG+KB2pUEd4PJ2ZjAQjN92trVieq3jHm
	 HdmxeFsRkbtXHU0wN14iinHYDJZxwzymVaBpbyj81XnEOTitfkQsBMst9xP8LE64EzELX
	 ji4k9eTHurGdbEWHVrfotKkvdG3RauUknrcMgtX9eNfZwDc+iFLpTVz1xjAPV4dnv5JJa
	 vHvxODgGSCHeOcUyRrH0bnr1Ud3FdOlhcjlcScbWELJmrm1qGeQpzY4M8odLH70DJCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196890;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=knE1auTTwettcxJp3cbkG5v1qsu4zFgmPsz11CM11bo=;
	b=pvZ2LhcNJpVyFxdNwmY5X6ffubKnvWE5Q88Vk3hrgb2HDMtaAIacQh2X7IbgbPwU9OW4
	 gZqPUXD2CfrZVUEMreVQ13E6hOI1Tbv5VCVcvq3wqauJjE+5DlOCowrXTkcvadiDxV8Mx
	 /EV7eAbTX7hkefqb96sC2kGCzq7kC1jh4fTn3Y5WXCqTf7wz6NT/U3FYXvwTzlckzK6Ju
	 q//TKwHby/Sv1FmSt/KH6kFfpc07GbBIIn/5+k6WW1sDwERVqJsaplXu4wGvmUY6XPIcO
	 j3pULyysj96gzLCBzl0IWIlmYeka/xqAT3eE2M9qVuknO/hj27fE7cwSdvU6C/vUFtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798196890;
	bh=knE1auTTwettcxJp3cbkG5v1qsu4zFgmPsz11CM11bo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fZKioI8SBggLBIvL2PmsWRH6Jf/wE2gPufDHM1ADQdLvcGbB1IBd80s1h5sPvszC0
	 hCA9dsqNros2DZsOy4f6vn0SUCpIE+QGz9jdsSBZErmYX99vm+9sgPY2BxZ/PfDYo3
	 OL5eNQTf3Ik7AVd18hZyM2zN2PZtbA1hsm9znS38Kxs4Cx4MBdw02AfZ5A7Gbd1gKj
	 npzfxfFUzJaPG+0JNz5CkBwXeS/Adi+r33L4JsW6Zgzh4qSygSr+7bS0Y2ypmg3TOw
	 5FlxyTEdzAUKe54amQHdLcON1N96VpgaqR9O4myPd1FS9XFtDVHKXP+70KHz1HTHgW
	 gCD4KH80hHvHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADEC780E1C;
	Fri, 25 Dec 2026 11:08:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E16775
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 56CE6605D6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QoOqdpdn4AWq for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9957E605C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=epYpS2Sg
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9957E605C7
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h39VxwAkyct6mh39VxErot; Fri, 25 Dec 2026 12:08:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798196881; bh=Sn1uhia29EshPtOwbEPrbQLMHJqcf7FUa8fvfcvLO4Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=epYpS2SglshlnfG3GMUlClb3osVfc96h+ZR1iqv/FHI0yPT98rxJ7g0Jxdd/xOUZn
 0DVZvh4cR4eKBWzoCNt3o65uVPlng38tJW7oVBPmqhVgXMYtP8uRlCimKyY2b/wYGq
 qYBYRCm6j+WHXVjN1WbAWap7c8wWuHyifX3AotI3y5SRai/qv16ELe9Qf+v4Y1J0Fp
 RYD/H4mzMtV5AfWAhM5OPmQjmMbdZCt5/EjwuSBCM5rZB3fmLB9wk+nJS5fBfFJD9s
 bJ0wI6oY1+57xyUFIsUifKOgLln8RjJ5xBrcsDu80VJm6+vz8UlcwlSY18vXT9Yurt
 tWfN2BSze/9/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Fri, 25 Dec 2026 12:07:49 +0100
Message-ID: <179819686951.2501686.2119598811981035924@benettiengineering.com>
In-Reply-To: <ayxAtmdLrVpTB6GH@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <ayxAtmdLrVpTB6GH@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPus00PXvLy0bSAKioLt1D+bpoZff9tRHQksds7d+jyKl9A2w6kAy7U6fKD4AMkudfn3rhvD5Hxkdq6M7X4MRcLLzudrrvZmPmB85zCx59i/SdYkt3P0
 W+O5yci0h424pD4IGZIsxBsH5atu6urWAzYSMhGWhRIk/9MjFNzuVX6vPTQ2KFFeSnqQvf17/w4Pscbco6iizIPuy02GhEddtMDyWlVXAWjjDZwKfT8vWqXV
 xe7vxYWibhtPuuJ5kS0ZSP/FHCniGlb3x/CIxie0OlAAVvIEp4ycrNpowa+h0/v30LdANv/jq73DtgulMqo7zSQh9TIlpzgPBK4fEbl1TXQ=
Subject: Re: [Buildroot] [PATCH 01/10] package/haproxy: fix build with -Og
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

Hello Thomas,

> Is it possible to unbundle xxhash, or haproxy doesn't allow that?

HAProxy has no option for it. include/haproxy/xxhash.h defines
XXH_INLINE_ALL and includes its own import/xxhash.h, so everything is
compiled inline and libxxhash is never linked. Unbundling would need a
patch and would only replace the header.

> (Also: curious to understand why this problem isn't affecting our
> standalone package/xxhash package)

xxhash.mk already passes -DXXH_NO_INLINE_HINTS, since 94b66fb49cd5
("package/xxhash: set XXH_NO_INLINE_HINTS").

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
