Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5258606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SfBLb9qj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PhdKt5hr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 914D840AF0;
	Wed, 23 Dec 2026 08:54:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWVmkxxZDPjX; Wed, 23 Dec 2026 08:54:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD4B44062D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016063;
	b=kqbMIn16Z3N/XAt0Si2PXA+Xl0/zOXMSnr8DRBO+i+K/Bj/KJFnkczdhRhm29BElCcrb
	 hkXTcr6ILv/PU6gR9knGiv6m9XeYE5CmUMhOBOA/FqrmOTewQxu7tUHvMj3DE/IPkp0On
	 cXvPAlY9kN6HSJpZshGEPaLjGsoUBgoKOEgXQUShrb/QN3DsbKaZ4cntw0l+akp4iPNry
	 V27kcYEJgiQFf9k6aKva8SdNlGwB7vmJ6JvUlVPI22XayQN0RETcTtxdImMIK7FnDCIpv
	 2cOkZKIP9Px7JBVl/WM2U+ZiHtS2zJcPJgjwIVVH5WGjOoAp/PEHgUuML/tTvCOBg0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=O8g40v0bxLxVcwg1o2yJl+q+VftAAwolfs27xBpCfAE=;
	b=Dk2B3qEWgqZ+Tk7nw47/aBCAcc+sFsxfhNGVUACf3CCjwZu4a64Fex90ewnV63J2CxLk
	 7043I8y84NkkIMgygEEdM3kR+NPpuidW1Pcsq1c6z+hrRDG/KbB+BQkyEoPuSU3jk8AkA
	 nTxiHLplCoTIAghF65NHmD4jbfp7j9rKPfUWFsf8f9Icr2zEENfGrDZYNq7d3NGh9uLeD
	 XwylNSwPqoioFYQ15zXYUgVAuuVRR7nbrgoHJ24sozUtTUTVWlYo71ixAIUC0XIr+MO0E
	 Oz1U0YbQEcr+m58yOF5tWXZPKCvb2qu7PnD+jGEfwAgx3iUCD2goA/VQOoZHE1oMFbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PhdKt5hr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016063;
	bh=O8g40v0bxLxVcwg1o2yJl+q+VftAAwolfs27xBpCfAE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SfBLb9qjP5gCB+x6mkhLaN6h8Jdm+E5AEsSGFf5vdcQ3Cmw8//Ce2aC/XVJTjPLV4
	 yZPXMoATkbc4LGGeJI2onANKaFBCBgWXAL3mGG8yxzxAPfuGIFgcfO6QdlA5nbjRM6
	 YCYzJC5wCCJMBFtPAikmXW8kA2QCSFdZIYC6Jg7ErvGZy7W59W3bB1VgtMC9UjBeSZ
	 4ANUeRhAlybGYWi2nwtWO45SPJk6Z0y2PRjZIeetxuIZBCc+RFzFs5VUbJsSXg+AeJ
	 5J7F61hSYHkF8VZi/7NHxbs0KDEq+F3ySVK8S4I0ggOIV+2CmOwoEhGX1fbl1GYTho
	 S5Q/TENRhbDtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD4B44062D;
	Wed, 23 Dec 2026 08:54:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C5B542F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AB7DA40AFB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFC0WR_mzNJX for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A709E40AF0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PhdKt5hr
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A709E40AF0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:20 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI72xQw4rV5J9gI72xChoe; Wed, 23 Dec 2026 09:54:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016060; bh=SDVlKqH86VFR8ItB3NqV+ot/LQYiYae3eHCyFevzgz8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PhdKt5hrPhI/jOH9aPyFyOlRePeND4o+r4SUsgc8MkYJvGsAXn86y3Q/FiRALkzCI
 1sfElYDjd7GqnSWcoIqPtrxrOiln3wiHJQGFFAs1yEMdnZDOIMz1XwfEtRM4lbrqD7
 fgcVUwWtIH4zFflHuLD5sp0AHwOtoNgyWT1GzyLVVAEbvMSP7RwOyWqmjSDoAMKuvG
 /rp8qCF0lnJmwuF1rojEczQ1piKaVVA6uMdRJeWqPV83XDwr49VDCJVeOcgRuzKmvt
 5lP90Zcy2ssQnMbcPUae2Ze9nRHtL7EggizZHeai8hr/1uGIOCCZBXxdcoM9uJVjjy
 yofp6seS2lyVQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:19 +0100
Message-ID: <179801602152.3730859.16420543225118676262@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428172743.2840-1-frcomdev@gmail.com>
References: <20260428172743.2840-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfC5FkrlM2+F2T3HTLrpB6DI3x2I6AOxMhThiBsvC30R4I33niz5EzyQVziJH3pVonYYexMIs8gL/yR0pywo55x932PnVpSIuV7YJ9jJ5G6R4uBMIzmmD
 az1b/OInUGR59Dxmb9MjsH8VX92Tk19Pn7EZFQTp/b0DpR4GRi/k44s2K77C5vYAhuhMSpochfVu4ZmNm97Mko255mGANDLxV8DmKr7VC+Evb0L++8mfGXIc
 Me6sN9+vnjRvPLWypf5hxQ==
Subject: Re: [Buildroot] [PATCH 12/13] package/python-azure-iot-device: new
 package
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

Hi Alexandre,

> +	source "package/python-azure-iot-device/Config.in"
> +	source "package/python-azure-storage-blob/Config.in"

Please move the second source line to 13/13. At this point in the series
python-azure-storage-blob/Config.in does not exist yet, so Kconfig
cannot read the menu.

> +    select BR2_PACKAGE_PYTHON_PAHO_MQTT

The 2.14.0 metadata requires paho-mqtt >= 1.6.1 and < 2.0.0. Master
ships 2.1.0. Could you address that mismatch and include a test covering
the MQTT client initialization with the version we ship?

> +PYTHON_AZURE_IOT_DEVICE_DEPENDENCIES = \
> +    python-deprecation \
> +    python-janus \

These appear to be runtime requirements. Please keep only actual build
dependencies here and use tabs for indentation in the recipe and
Config.in.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
