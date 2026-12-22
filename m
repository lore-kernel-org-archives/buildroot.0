Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48D3606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PClCaAeu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=j06fjS6/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADB7860816;
	Tue, 22 Dec 2026 17:46:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y09MEEQ58kot; Tue, 22 Dec 2026 17:46:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5254608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961596;
	b=Y+LR1vZb7ofQdQIR/2lY0FgP0H68B90/ND+04AttduXgPrCaAhCyatMOZTc1EkmfMVok
	 WSbpbZEiivwpLGH5Z+XZhzdQ/5HhEan1vnQWb4tM8zVZDaPUmwlqWEtT4S50aHLh1363s
	 5yXgqS4LtcHHj7zcfQrt5bMuf3YnAQmM+kauQz4EGC7csjMTnHeWnIkJoTeg8fPxnsGXo
	 hXXqUdkLZo9UtR0HmFqzYeeuNf3Z2pt0cvMpL4ETZEYs93nTKhWZeR1KGI4fHZVCOeXkT
	 2nhSZyvzYNn6eql0T0bMQr0k0rvMJ+R827MrLFHtHu6gAF1YuiKWC18CeJJvGjWe2/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IdAdx/k7Ptyo4c3CTE8lRXGyukuF/xAWRMv6pfICpO4=;
	b=dPM/vQYNo1rbypuWmNuaACW5QbTHigXKxAiqgmoG82PD34Mds/4WMMr0C55GlJJlp48I
	 45athmxZYqIbnXI/HzPZ34bjwa9C1f8YeFKeVWXV2JG2lY/HrWM91f7/LErEd6XL69xuh
	 dj77u++FQzl46hc1yDUecLA7Cw4Ny0UqDw3f6YjfWtDhrRmIFS4JXh7P0wJ4SDgY9KVgC
	 F3R7xF0nVyvxm6rzvoSTcfdJyrOA5KDSi4yydVJvD0Vd13sKm/gjG8AC+7iPzro06vums
	 fQKnu5+Tu5wygyaeFvkjxvBrFkPM7EDezZcY5nAoOdIl2117NJqQ/Kl5hW00u22Cw1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961595;
	bh=IdAdx/k7Ptyo4c3CTE8lRXGyukuF/xAWRMv6pfICpO4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PClCaAeuxJaDXvm2g9kW26Hf4D7UUmi/yKuDQKndrZ0KYn+cZEgbE5gNgxc/jgQD7
	 yl/GYWNuARcjhQtGq1vr8BZknQ4Ru+CJeebio/WmvH3oA/8GFjqAhkAB3Tza+2DdTQ
	 VjRUx25iDGmnsea1hwMJZ85jalKDzfTCJaJcz5udo01SiH/4Vah9DwHcfZKIBPDh2c
	 QaRyYoioxAaUzet64VIqJf/YHpvj7ulRWPHryvSmJ7+k6TEkoOT4iOCBdbHJZkmIJp
	 jzsEDoiqHg1PQNBxw5AHO3vo/3aRpKoCgX6W5XJ8xBKS+w/lMqMPus3P2C19gYRDsQ
	 2EiiYiXUU63+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5254608D2;
	Tue, 22 Dec 2026 17:46:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63D8E105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6185080DF3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c_2ZvUYthH6X for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 699D480DE7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=j06fjS6/
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 699D480DE7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3wTxQIzuW4Wdg3wTxeFp4; Tue, 22 Dec 2026 18:46:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961590; bh=8Ws0UeSfqhOByv74ijDbtvapXr5avLZj83yoGzbETw4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=j06fjS6/BTiZLaUyG7qraHyBWNyEJItVoZ59lIA+YzY5EIH2GcWCnRgMZOHyyATWC
 fWdw2IFTilJskU9VEl4XSWLNA5570KbBkyDUAli2xJNxnnhB7VWX3HRZ2UpKsNN9GW
 ShzJFgW5mESLDb6bhcZ5/yAlHXjFAaRPdorz9DCKaJs6gqcwTwk6HvLS12z9uqY0d9
 oFNWdisnBYSCWGdomPNlVpXoU9hboAM+ujhu+Ae7FCvGqLyj7rJ8MCa0YudfggERvj
 GmsNffJFohFqLQxXInvQ1SfA2N+Q83vFriiDdGyLlMaJfhUYOq5hTjhn+PJxlD3LON
 ai2C9YkCuo3Sg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:29 +0100
Message-ID: <179796149703.934420.15678328529137133798@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105132258.1868556-3-yegorslists@googlemail.com>
References: <20261105132258.1868556-1-yegorslists@googlemail.com>
 <20261105132258.1868556-3-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGAJXP/qfiZ7/rGtAyuQApl2Ez3fE7a4FHY/Rf6UCM+LKMYS4SHZB7wL8EBTuZMf3PLYt72APjlSuphc2Q8rjmbN8NDwclX5d/9kNQCF4Q66270t2Mz1
 V/Ex0VZjDkg5T3x9V01A61ziYWwrHYgmRjRSQ+Y3A1FizWPh0BOLdgtLSrhpmCc554AC59tfo4a3MuI+lqVmh08dmSJtYesgA/jORyrxltx5MWLyFQtVWz0+
 iAZaQuBdI3ul92E5gS4XFK+YuQCxiSTyxPiUZ7taS6l3WHuXVIrOohqEdJ/mNoFCMVAyVrcOnV1tqNUBZQedfg==
Subject: Re: [Buildroot] [PATCH 2/5] package/libdvbcsa: download from
 download.videolan.org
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +LIBDVBCSA_SITE = https://download.videolan.org/pub/videolan/libdvbcsa/$(LIBDVBCSA_VERSION)

I downloaded libdvbcsa-1.1.0.tar.gz directly from the proposed
download.videolan.org URL. Both SHA-1 and SHA-256 match libdvbcsa.hash.
The new site avoids the mirror selection step while keeping the same
archive.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
