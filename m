Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5AD606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZQuw1t7t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P5EKMEga
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96A4E80DF3;
	Tue, 22 Dec 2026 22:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eZUi0UgRSR-e; Tue, 22 Dec 2026 22:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF4FB80E1F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980046;
	b=pfg1VHT1ti9fl0uDj7o+6ZyOZ3zHz1e5PpzYrljy8IlMlCEjW6I99uKx218TjGXD9EvX
	 qA5295lDy5Fa9nuIC+fg8wFDQl+dbyN81tQO7B/XEov91AVMkQywD376gplsyOZcNvpN8
	 VHb8mzVtUXaHxgHu/7rn2afQbgU8hN3MrDIWnULtj7tXEVb8qPlZ9VQhiui5Fus9xC9On
	 jPXAjdQJvvxETBcChjqrpgNodtfDfE7Y9rpBSsEQLXZpraZ4h3vm7aG+4vjjRT1WLupXZ
	 GCfCbSwMpasC0rqbr0EYMsYjLp05O7oB+W78FTEcA2aT3Y9pcyEO+JCNHqFwuRWQ0FA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=alufu7T603sGn5w7FCHq9hZgns8Q9q5ObPnWI8lbUVQ=;
	b=ZOi6NOug+v3fNMqJ0XRWBMmnTb1+sWjAgV29pxh7x2NzuQETHcKI4gRnrZ6Q3/Lp9oGB
	 nS2dRp2Dhdpl542yEUl2NyGUbpyvvESTMAar8KxAXtwVSHC2K1NIRy/6ua3UqCt4JBzGI
	 JrhugWt/XahEVduTIt+4HnCOZCbiXQYXueJWRqriAYWkHVX6sIT6FWm/8TtX/IiOH91az
	 Y3UEUbrsh7a8LzPC8jTDz+q+i9aaCuhZCBS58TiCf9/+muomMPuB5CyQ68I53UZvTB3bX
	 NCBdBW0Lp7HyQSsoUaphHIUJQMcPPfXHgxet7cr2tuL+2dOumjjAGdL8RtMma0Kng7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980046;
	bh=alufu7T603sGn5w7FCHq9hZgns8Q9q5ObPnWI8lbUVQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZQuw1t7tmgfsHzfgEWwiXIh590fq66KTmTEtxDgVl8bD7hyoML25B5AEIDkW32GbL
	 oDaq8ynF9A9BX1/a3TZtwKaqwry9P4dmcxCnA26C4aDwz0iGlScPSMa2XPjOmkfsmK
	 UuozQCADtKm/B8MRM1nAsQcT7DjazIy5/YO0njMDvU9saBafgAJiGZY6n/EfO6z3Ma
	 h7VmpvVQ2VYtKzZ4soYI+59WPOdlDLVDdDanmX/CJ/tVUyZaTFAIVkdbrr1YrcBanx
	 35GXLkutO19x890AVMEUeYTe0c+KkmtUVTZdDDhswITcMuPKhOrBDCYRb428oJ07x5
	 UeO7G1yrGNRGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF4FB80E1F;
	Tue, 22 Dec 2026 22:54:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 684B130A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 59CE060AD7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4yh89OAes3EA for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:54:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2CAF460AB7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=P5EKMEga
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2CAF460AB7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8k7xSD1CW4Wdg8k7xf54I; Tue, 22 Dec 2026 23:54:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980043; bh=NEoRjrTQfdhlaCUM99wVCc4oFmzsgScAVjX2KOTr564=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=P5EKMEgaBQqYwSZdEvB0E42c20CjaHfgnuVhbDsdryMEkaALFOGDBubFqa+Yy7fqG
 IlFIVleczomsKDH5hzf70upAXuWRzYNdwX7La/LB8nTD7ahHept4zTpma12kHZnbwo
 wUGPnZ5iaZVF3B9wglfxJpnNAC5D+yPp2MxrnnllLhhsH0gD9zFsUfKD5kPdxLJuwR
 pASS5bh2EtxuVXOsYizL3byvqe02iMHmvMt3iIdDFotsRoSn6ffFltkBSZonBPYFc6
 9+GA4uTW/XqIZLlr09skNleLsjjEgJbG1SxSenFMdJoCfhH2geu49cIe8tkLPPpZSA
 VIqVX/k3YHWNw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: William Sherrer <william.sherrer1@gmail.com>
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 23:54:03 +0100
Message-ID: <20261222225403.1491307-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260312173714.1428063-1-william.sherrer1@gmail.com>
References: <20260312173714.1428063-1-william.sherrer1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCYBtL55DM/OW3zKo6rErfqf79rnuoMoh2alzwEy99guFJX8KOSS2EE4xdHdEb8+KAw5jf6b55WPF0b9gLWrZB2MyoF2zGJC4m/y2+PKBz329i4anbOR
 8kdN/OVSs2YLP3lvzTS48iPIbl1fHAYHboDvOuFlJYh69Smon1DvINHnYegj31a94Hl6kZQqLSxbgKpdAo2QX6XC9aixnKAtiffeX1MIbBDIRuCWViLZ+I3U
 NlI3BV0/OgCr8ICHyx6/Vrh7FNEEDTItmGXlM5Uc7tI=
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-cargo.mk: add option to
 vendor crates offline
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

Hi William,

On 12/03/2026, William Sherrer wrote:
> This commit adds the `--respect-source-config` flag to vendor command in
> offline builds. This gives the developer the option of adding a custom
> .cargo/config.toml in the build directory which points to an offline crates
> mirror or registry.

> +ifeq ($(ONLINE),n)
> +$(2)_DOWNLOAD_POST_PROCESS_OPTS += -r
> +endif

ONLINE isn't defined anywhere in Buildroot, so this condition is never
true and -r is never passed. How did you set it?

>  cargo vendor \
> +    "${respect_source}" \
>      --manifest-path "${manifest}" \

and this breaks all the cargo downloads: when -r isn't given,
"${respect_source}" is an empty string, and cargo takes it as the
[path] positional argument. With your patch applied on current master
(033496e3b6), and BR2_BACKUP_SITE="" so that the vendoring really
runs:

  $ make ripgrep-source
  ...
  error: a value is required for '[path]' but none was supplied
  make: *** [package/pkg-generic.mk:179: .../build/ripgrep-14.1.1/.stamp_downloaded] Error 1

while without your patch the same command vendors the crates and the
tarball hash matches. It must be ${respect_source} without quotes, or
better an array, or simply pass the option only when it is needed.

About the approach itself: cargo vendor ignores [source] replacement
unless --respect-source-config is given, so the flag is needed, but
then the config file must be somewhere cargo reads it.
support/download/cargo-post-process runs cargo vendor in the temporary
download directory, with CARGO_HOME=$(BR2_DL_DIR)/br-cargo-home, so
the natural place is $(BR2_DL_DIR)/br-cargo-home/config.toml, not
output/build/.cargo/ as the documentation patch says. Please describe
how you tested it.

Note also that with a source replacement the vendored tarball would
not be reproducible anymore against the crates.io one if the mirror
content differs, so the hash check would be the only safety net.

A few other things for a v2:

> +# If building offline, and the package needs to vendor offline, 

 - trailing whitespace
 - "registeries" -> "registries"
 - Cc: of the infra maintainers is missing (see
   utils/get-developers)

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
