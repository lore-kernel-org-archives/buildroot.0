Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4936606A692
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=moPOs3Il;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RIexp3Wz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A306C80E65;
	Tue, 22 Dec 2026 17:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jTdNG76eA7lL; Tue, 22 Dec 2026 17:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0F7980E59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961554;
	b=IkirHG34JDZ6XeTapm+lQ7flCPXH2k1hTaN4wNA8LtFe0spjOXKl1V7ZRX4omCTQP8Sg
	 QC/aL60gCE1N/QRUUmuLYZrv53vyzpDlZZE1JBB4frz38/kmqzvzVxJX4WmMaOPyFKz9/
	 cxvWciQiZaHRzbALFcPcKVo9YBp/F14TYT/VmWqQkkgwkvYkBXjAGtvZDUnVx5uC05bjp
	 eaScKYBdyl94IOoi8pfa58NvCuucC4RhIRlEJsch4xYhM6enaUaH3SBCJImX0MQdp/bL5
	 xahXox7xsPLRBGU0OyLDXQ0WGf8MGazlqiyBKji/B/cspk9m39nTkFuKPRWTVGsp++w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=viLn3P2aqdhfuD/QrNaS3HJYS+DCVit7mLQDcGnr7s4=;
	b=hkNRS7CmE5hILlkeJiN+Lmd7mj1KtsoEJoxNCTGdCZ6DkaqjI9DdekcZZCEDp9y0tTFt
	 RysHHI3kI3zWXQ+FklyEbD5fqS/12bPzbvg1djhOGY8Obkx99VQJgIglv8vI1rAVohpD7
	 GTMxjvBPLkv8kAmJpNc6ILZonsVCcnQ5vm1Ry/jaPotiIvj9xXDbucUb5VaU11oHsm3t3
	 zk8SgkHJEb7A1Tkw9J36hfUVVGjvbmCxJiYjUtq6j2midu/OY6M0Je+AiwPCNWECk+t0B
	 DEaClXqjQg+XBd0MPBiVQ0XR0g6IB/ojGvSTDR/Hwc0E0Yzpt4sJLcZkRWULw7Ihx6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961554;
	bh=viLn3P2aqdhfuD/QrNaS3HJYS+DCVit7mLQDcGnr7s4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=moPOs3IlzVKifcPcYAkyhvkAtohC1aLmNyv2aONf5ggFfyE7P23HYYNfKCBH+h+63
	 WPWRJGdhzsqeOK9kTr2kG4r25Vnme+kIFq/3aOeFERRusG2/AhgYXA+a6Y59ZPG/zr
	 89kHF91oQ1Akc+9O5plbAwOxLhPSU/h3aoFg8OzNPnQ+YVBv+JbS6YVq3s3AqxzQSY
	 qg6ztL7bdZDLgEpVv0LXsVPiHE1iPV1CK9fHXvxL/0kD/2Ggsi3vRbFcGhPfzYNZHB
	 UyBZH1RpMGAW5ZolyppWth/Us+dAXVrLDnyj7KvmLNUCktgxEzYPoF5Xt1Q6gayfnF
	 1e5skSovpcDaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0F7980E59;
	Tue, 22 Dec 2026 17:45:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C5A4F352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ABCE040149
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvGfPoo_WfRh for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BFB3B400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RIexp3Wz
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BFB3B400C8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vnxQIdYW4Wdg3vnxeFcN; Tue, 22 Dec 2026 18:45:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961547; bh=uJ/AC7RFvyts5fYi17pjkLnsrb08GYd0UEESQNUOkL0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=RIexp3WzawqjvRU7OJZ02zTdszNzIfZCviGk78+CMk+VMt+Ur8exvXxspITWYyeBn
 MQuf5CTryccTz18lAgJzXvjuDYrr75ExQSKcwxikNyC/LwhRxRCRplpwCDcBHvbz6e
 CJdc4HGb9+PQA0HGjJtwEJPKL9N2of4F1xopAXdn0aHHpGvsP9X4v54BPEMoyuOtIx
 BkROsKzN3jMG9vSvJIGbP+ynH6XsQBZIQ5X7D5eF7+JdD/5c0cRBg3deb31adwNcf7
 V7J1m6XRpSGFl7yhj1BxRweViGd8ptyudCY4VXABQ7Gyhh2tqWxz/K/TowHfubzGAD
 F96se5a16iE+Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:47 +0100
Message-ID: <179796149663.934420.4554374916519582629@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261031095607.462527-1-yegorslists@googlemail.com>
References: <20261031095607.462527-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfErJW1JgfxcIhsSeOge4FFztQkhe5QvN/nfzhLBh3khjpimObs4blVUHYOthDaSLj3JwwCHLTpSbYs0SJkIXuptgWTvkXvG/jm94xukD7KMy1EbPOlBn
 qvxpp0o+vBqtaJTQNceIaguV++vchWNaWTsVrq0QHR9sSsmZG3IYOoSh5UqWp32Acr3YxVVM8omdMjkyJ5tvSDU65ToWzh/1jRnJdR0GqWxWAZAUuycdFlAE
 ggdXAYhHNjRxWoWHtUQePddSNENqeVqFIqvPjT2I40ieh/n8QMOl2mAfYOYzcySGgQqYSL0x9Ke2oJ6XZR1EDg==
Subject: Re: [Buildroot] [PATCH] package/libunwind: fix build in Thumb-1 mode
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

Hi Yegor,

> ++#if defined(__thumb__) && !defined(__thumb2__)
> ++__attribute__((target("arm")))
> ++#endif

I reproduced the low-register error on the ldmia restoring r4-r12 and lr
with Bootlin ARMv5 uClibc and BR2_ARM_INSTRUCTIONS_THUMB=y. With your
patch libunwind 1.8.3 built successfully. The guard keeps the ARM-mode
attribute local to the affected function on Thumb-1.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
