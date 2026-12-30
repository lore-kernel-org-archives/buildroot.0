Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FDD606A685
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 14:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=axB3AVs1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E05A140597;
	Wed, 30 Dec 2026 14:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 08G0wNsvfiRY; Wed, 30 Dec 2026 14:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F5744055D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798640528;
	b=rD5LHvYa+lyf5la5NlITz5H3XNzwzjPL5Taa5IDZ455ulBMmwes81VtHnbfC29jDub7e
	 vR3j1ce2ju/kobErBzXMaRSmKhH9d98hwyhUpuy/DiGc/Pybbvri/avbFt5f+fro5fPJu
	 yWQTd7Mr/KRdI3UyMY/8Xs+xnUXWfwOTyZL2BR0M3SJhCBckjrCCoNEhjLKI++Rad0je1
	 aaxcI4maTqNwXv7P9ettjm7l/q6of64OQg4QU7/gmcuVtSF3P1yI4zvdLwS0NF0abnBqw
	 DhkaFyr/G9SB8P4zRQtyHysR2Ss9A5iHRTI6gqSlz2H2TnHOE6jGQCcEvyfN8NB4Etg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798640528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=I2mgSVIOvrxSN1ud9kwGG7XqHMre3mYEFhHwtNYb6cs=;
	b=SX1akyXDthII3QXF5cPFOtOF+ljRJ44I9Kt/oPNeVEjl2H1qqch+OetNiA9ZgTqt0+wy
	 MXkYwrJlpbVayXuYuL8wutfVhjvxuUnALNphEpuzREshsUEkLbiNLmkvuVSyHdZ5BK4Et
	 b6CyPOgKJNs8zuTTtLPms0zLTaQcN9JKqcxV/h/JbmEHuNeMD8WGlUjNef1kHOJUfUf7L
	 0294C7mykYnBneQGSx4S0TCPhfGpCS5UEB5rfbLsA6l+mxch2drUU/Y0JAnUVqiwfY6/t
	 wbGpZywj9voZziLn9t+3Cs8OVQAVnNOUac7422xztHvvzbUncDDsd2+fzj+mGBZbvRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798640528;
	bh=I2mgSVIOvrxSN1ud9kwGG7XqHMre3mYEFhHwtNYb6cs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=axB3AVs1wkG/Y/BRMO9Pas2/hS6q6RYM5voTaS93+TxZfXea8HISEKnSpBP7SgxP8
	 Al/lZQE8VyQDxx3S3aGofK4qK52MVl7OK+q0acsXLyiYMmoOw+3LTwy0j8Epr2fXRo
	 tQqHplJ2iH6i6G0wcyPHABghthB2LzFGSAh9yNm0QhW1nYwCs4njfPCHAqwwoeSkmR
	 zaFnMR5KpgSvhYpEU8IsOb/L95IQZjihdIrKnZST03UX+EHm4tWJqZ61Al3yr3IhlU
	 u1L0lK5i5bs9Q7wxgBPZgAYLa3fTsFUzACib74CeoZ06GKuSmaXcibhpDYC8+Sys1/
	 L6CoUrQRnIBXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F5744055D;
	Wed, 30 Dec 2026 14:22:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED7B4106
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 14:22:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D34E94055D
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 14:22:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MXjrBeLYEOxB for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 14:22:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C73374053D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C73374053D
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 14:22:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 631064E41B40;
 Wed, 30 Dec 2026 14:21:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 361DF604C9;
 Wed, 30 Dec 2026 14:21:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2A0BA11550051; Wed, 30 Dec 2026 15:21:51 +0100 (CET)
Date: Wed, 30 Dec 2026 15:21:50 +0100
To: Michael Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azUH8MJBVXlsfGgj@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-6-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230124832.885341-6-michael@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 05/29] package/pkg-generic.mk: integrate
 shared state cache
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 01:48:03PM +0100, Michael Trimarchi wrote:

> diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
> index c11afe1068..a6db4c0545 100644
> --- a/package/pkg-generic.mk
> +++ b/package/pkg-generic.mk
> @@ -1,3 +1,29 @@
> +#
> +# Some packages install libtool .la files alongside any installed
> +# libraries. These .la files sometimes refer to paths relative to the
> +# sysroot, which libtool will interpret as absolute paths to host
> +# libraries instead of the target libraries. Since this is not what we
> +# want, these paths are fixed by prefixing them with $(STAGING_DIR).
> +# As we configure with --prefix=/usr, this fix needs to be applied to
> +# any path that starts with /usr.
> +#
> +# To protect against the case that the output or staging directories or
> +# the pre-installed external toolchain themselves are under /usr, we first
> +# substitute away any occurrences of these directories with @BASE_DIR@,
> +# @STAGING_DIR@ and @TOOLCHAIN_EXTERNAL_INSTALL_DIR@ respectively.
> +#
> +# Note that STAGING_DIR can be outside BASE_DIR when the user sets
> +# BR2_HOST_DIR to a custom value. Note that TOOLCHAIN_EXTERNAL_INSTALL_DIR
> +# can be under @BASE_DIR@ when it's a downloaded toolchain, and can be
> +# empty when we use an internal toolchain.

This comment is now very far from the actual code doing this libtool
trickery. It should be moved back.

> +#
> +$(BUILD_DIR)/%/.stamp_staging_installed:
> +	@$(call step_start,install-staging)
> +	$(if $(SSTATE_PHASE_HIT),\
> +		@echo ">>> $($(PKG)_NAME)  Skipping install to staging (sstate cache hit)",\
> +		$(sstate-install-staging-body))
> +	@$(call step_end,install-staging)
> +	$(Q)touch $@

Not clear why this gets moved here. All makefiles for stamp files were
originally grouped together, and in the "logical" order, i.e download,
extract, patch, configure, build, install. It should probably be moved
back?

Not sure why we need another make target for this though, but I
haven't read the full patch yet.

>  ################################################################################
>  # Generic package infrastructure
>  #
> @@ -58,8 +84,10 @@ GLOBAL_INSTRUMENTATION_HOOKS += step_time
>  # This hook checks that host packages that need libraries that we build
>  # have a proper DT_RPATH or DT_RUNPATH tag
>  define check_host_rpath
> -	$(if $(filter install-host,$(2)),\
> -		$(if $(filter end,$(1)),support/scripts/check-host-rpath $(3) $(HOST_DIR) $(PER_PACKAGE_DIR)))
> +		$(if $(filter install-host,$(2)),\
> +			$(if $(filter end,$(1)),\
> +				$(if $(wildcard $($(PKG)_DIR)/.sstate-hit),,\
> +					support/scripts/check-host-rpath $(3) $(HOST_DIR) $(PER_PACKAGE_DIR))))

There's an extra indentation level added here, for no reason.

If I understand the change here, you want to skip running
check-host-rpath when we had a cache hit, because it was already run
when the package was first installed. So instead I would move this
logic out of global instrumentation hook (in a previous patch) and
into the .stamp_host_installed stamp file itself. This way you can
already call support/scripts/check-host-rpath only in the case when we
did the installation for real.

>  endef
>  GLOBAL_INSTRUMENTATION_HOOKS += check_host_rpath
>  
> @@ -121,24 +149,45 @@ endif  # PPD
>  # $(1): base directory to search in
>  # $(2): suffix of file (optional)
>  define pkg_size_before
> -	cd $(1); \
> +	( set -e; set -o pipefail; cd $(1); \

Change is unrelated, could be in a separate patch.

>  	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' \( -type f -o -type l \) -printf '%T@:%i:%#m:%y:%s,%p\n' \
> -		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).before
> +		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).before; \
> +	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' -type d -printf '%p\n' \
> +		| LC_ALL=C sort > $($(PKG)_DIR)/.files-dirs$(2).before )

So you're also adding the list of directories into
.files-dirs$(2).before? Could be done as a preparation commit.

>  endef
>  
>  # $(1): base directory to search in
>  # $(2): suffix of file (optional)
>  define pkg_size_after
> -	cd $(1); \
> +	( set -e; set -o pipefail; cd $(1); \

Separate patch.

>  	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' \( -type f -o -type l \) -printf '%T@:%i:%#m:%y:%s,%p\n' \
> -		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).after
> +		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).after; \
>  	LC_ALL=C comm -13 \
>  		$($(PKG)_DIR)/.files-list$(2).before \
>  		$($(PKG)_DIR)/.files-list$(2).after \
>  		| sed -r -e 's/^[^,]+/$($(PKG)_NAME)/' \
> -		> $($(PKG)_DIR)/.files-list$(2).txt
> -	rm -f $($(PKG)_DIR)/.files-list$(2).before
> -	rm -f $($(PKG)_DIR)/.files-list$(2).after
> +		> $($(PKG)_DIR)/.files-list$(2).txt; \
> +	LC_ALL=C sed 's/^[^,]*,//' $($(PKG)_DIR)/.files-list$(2).before \
> +		| LC_ALL=C sort -u > $($(PKG)_DIR)/.files-list$(2).before.paths; \
> +	LC_ALL=C sed 's/^[^,]*,//' $($(PKG)_DIR)/.files-list$(2).after \
> +		| LC_ALL=C sort -u > $($(PKG)_DIR)/.files-list$(2).after.paths; \
> +	LC_ALL=C comm -23 \
> +		$($(PKG)_DIR)/.files-list$(2).before.paths \
> +		$($(PKG)_DIR)/.files-list$(2).after.paths \
> +		> $($(PKG)_DIR)/.files-list$(2).deleted; \
> +	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' -type d -printf '%p\n' \
> +		| LC_ALL=C sort > $($(PKG)_DIR)/.files-dirs$(2).after; \
> +	LC_ALL=C comm -13 \
> +		$($(PKG)_DIR)/.files-dirs$(2).before \
> +		$($(PKG)_DIR)/.files-dirs$(2).after \
> +		| sed -r -e 's/^/$($(PKG)_NAME),/' \
> +		> $($(PKG)_DIR)/.files-dirs$(2).txt; \
> +	rm -f $($(PKG)_DIR)/.files-list$(2).before; \
> +	rm -f $($(PKG)_DIR)/.files-list$(2).after; \
> +	rm -f $($(PKG)_DIR)/.files-list$(2).before.paths; \
> +	rm -f $($(PKG)_DIR)/.files-list$(2).after.paths; \
> +	rm -f $($(PKG)_DIR)/.files-dirs$(2).before; \
> +	rm -f $($(PKG)_DIR)/.files-dirs$(2).after )

All this stuff could really be done in a separate preparation commit,
which would allow to understand what's going on.

> +# sstate-expected-phases
> +# List the install phases that a package is expected to provide cache
> +# artifacts for. Empty install phases are still captured as valid empty
> +# tarballs so that the manifest is complete. All destination directories are
> +# included because a package's install/hook commands may legitimately write to
> +# more than one destination (e.g. a target package installing host toolchain
> +# symlinks).
> +define sstate-expected-phases
> +$(strip target staging host images)
> +endef

sstate-expected-phases = target staging host images

BTW, these are not phases, but rather "locations", so maybe
sstate-installation-locations, or something like this?

> +# sstate-compute-hash
> +# Called from .stamp_sstate_checked to compute package state signature.
> +define sstate-compute-hash
> +	mkdir -p "$(SSTATE_DIR)" "$(SSTATE_HASH_DIR)" "$(SSTATE_STATE_DIR)"; \
> +	$(TOPDIR)/support/scripts/compute-hash.sh \
> +		--pkg-name "$($(PKG)_NAME)" \
> +		--pkg-dir "$($(PKG)_PKGDIR)" \
> +		--config "$(BR2_CONFIG)" \
> +		--state-dir "$(SSTATE_STATE_DIR)" \
> +		--log-dir "$(SSTATE_HASH_DIR)" \
> +		--output "$(@D)/.sstate-hash" \
> +		$(if $($(PKG)_SOURCE),--source "$($(PKG)_DL_DIR)/$($(PKG)_SOURCE)",) \

Is this one important to track? Shouldn't we just hash the hash file,
and that covers _SOURCE, _PATCH, _EXTRA_DOWNLOADS in one go?

In fact here I don't think you're handling the <pkg>_PATCH variable.

> +		$(if $($(PKG)_OVERRIDE_SRCDIR),--override-src "$(call qstrip,$($(PKG)_OVERRIDE_SRCDIR))",) \
> +		$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/*.patch)),--patch '$(p)') \
> +		$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)') \
> +		$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
> +			$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/*.patch)),--patch '$(p)') \
> +			$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)')) \

Shouldn't you use the same logic as $(BUILD_DIR)/%/.stamp_patched, i.e
pkg_patches_dirs:

	$(foreach dir,$(call pkg-patches-dirs,$(PKG)),\
		$(Q)$(APPLY_PATCHES) $(@D) $(dir) \*.patch$(sep)\
	)

> +		$(foreach f,$(call qstrip,$($(PKG)_KCONFIG_FILE)) $(call qstrip,$($(PKG)_KCONFIG_FRAGMENT_FILES)) $($(PKG)_SSTATE_EXTRA_FILES),--extra-file '$(f)') \

Kconfig files are really specific to the pkg-config.mk infra so I
would leave it to pkg-kconfig.mk to add them to
<pkg>_SSTATE_EXTRA_FILES.

> +		$(foreach e,$($(PKG)_EXTRA_DOWNLOADS),--extra-source "$($(PKG)_DL_DIR)/$(notdir $(e))") \
> +		$(foreach dep,$($(PKG)_FINAL_RECURSIVE_DEPENDENCIES),--dep $(dep))
> +endef
> +
> +# sstate-check-cache
> +# Check whether a complete, manifest-validated cache entry exists for this
> +# package. Sets shell var SSTATE_CACHE_HIT to "yes" or "no".
> +define sstate-check-cache
> +		SSTATE_CACHE_HIT="no"; \

Indentation is off.

I'm not a big fan that this sets a global shell variable
SSTATE_CACHE_HIT. Can this information instead be returned by this
function?

> +		SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" 2>/dev/null | tr -d '\012' || true); \

What is the tr -d '\012' doing? I've seen it in several places.

> +		if [ -n "$${SSTATE_HASH}" ] && \
> +		   $(TOPDIR)/support/scripts/sstate-artifacts.sh manifest-verify \
> +			--manifest "$(SSTATE_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.manifest" \
> +			--package "$($(PKG)_NAME)" \
> +			--hash "$${SSTATE_HASH}" \
> +			--phases "$(call sstate-expected-phases)" \

Just $(sstate-expected-phases), it's a not a function that you need to
call.

> +			--dir "$(SSTATE_DIR)"; then \
> +			SSTATE_CACHE_HIT="yes"; \
> +		fi
> +endef
> +
> +# sstate-restore-all
> +# Restore every phase listed in the cache manifest in parallel and check
> +# the result of each restore. On failure, invalidate the manifest and mark
> +# the lookup as a miss so that the package is rebuilt.
> +define sstate-restore-all
> +		HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \

Indentation is off.

> +		mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)" "$(@D)"; \
> +		SSTATE_RESTORE_FAIL=0; \
> +		SSTATE_PIDS=""; \
> +		while read -r SSTATE_TAG SSTATE_PHASE SSTATE_SHA SSTATE_SIZE SSTATE_FILE; do \
> +			[ "$$SSTATE_TAG" = "phase" ] || continue; \
> +			case "$$SSTATE_PHASE" in \
> +				host) SSTATE_DEST="$(HOST_DIR)";; \
> +				target) SSTATE_DEST="$(TARGET_DIR)";; \
> +				staging) SSTATE_DEST="$(STAGING_DIR)";; \
> +				images) SSTATE_DEST="$(BINARIES_DIR)";; \
> +				*) echo "WARNING: unknown sstate phase '$$SSTATE_PHASE'" >&2; \
> +				   SSTATE_RESTORE_FAIL=1; continue;; \
> +			esac; \
> +			$(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
> +				--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
> +				--dest "$$SSTATE_DEST" & \

If I understand correctly, we're always going to call
"support/scripts/sstate-artifacts.sh restore" to restore all
phases. So it seems a bit silly to me to have this logic here to loop
on all phases in the makefile. Why not push down this logic into
"support/scripts/sstate-artifacts.sh restore" which would really
restore the whole package (i.e all phases of it).

> +			SSTATE_PIDS="$$SSTATE_PIDS $$!"; \
> +		done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
> +		for SSTATE_PID in $$SSTATE_PIDS; do \
> +			wait $$SSTATE_PID || SSTATE_RESTORE_FAIL=1; \
> +		done; \
> +		if [ "$$SSTATE_RESTORE_FAIL" -ne 0 ]; then \
> +			rm -f "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
> +			SSTATE_CACHE_HIT="no"; \
> +			echo "WARNING: sstate restore failed for $($(PKG)_NAME) - rebuilding" >&2; \
> +		else \
> +			while read -r SSTATE_TAG SSTATE_PHASE SSTATE_REST; do \
> +				[ "$$SSTATE_TAG" = "deleted" ] || continue; \
> +				case "$$SSTATE_PHASE" in \
> +					host) SSTATE_DEST="$(HOST_DIR)";; \
> +					target) SSTATE_DEST="$(TARGET_DIR)";; \
> +					staging) SSTATE_DEST="$(STAGING_DIR)";; \
> +					images) SSTATE_DEST="$(BINARIES_DIR)";; \
> +					*) continue;; \
> +				esac; \
> +				case "$$SSTATE_REST" in \
> +					""|/*|*..*) continue;; \
> +				esac; \
> +				rm -f -- "$$SSTATE_DEST/$$SSTATE_REST"; \
> +			done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \

I am not following what this while loop is doing in the success
case. Removing stuff, but what/why?

> +		fi
> +endef
> +
> +# sstate-manifest-publish
> +# Publish the completion manifest after all phase artifacts exist.
> +define sstate-manifest-publish
> +	HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
> +	$(TOPDIR)/support/scripts/sstate-artifacts.sh manifest-publish \
> +		--dir "$(SSTATE_DIR)" \
> +		--package "$($(PKG)_NAME)" \
> +		--hash "$${HASH}" \
> +		--phases "$(call sstate-expected-phases)" \
> +		--base-dir "$(BASE_DIR)" \
> +		--host-dir "$(HOST_DIR)" \
> +		--staging-dir "$(STAGING_DIR)" \
> +		--target-dir "$(TARGET_DIR)" \
> +		--binaries-dir "$(BINARIES_DIR)" \
> +		$(foreach phase,target staging host images,--deletions '$(phase):$(@D)/.files-list$(if $(filter target,$(phase)),,-$(phase)).deleted')

What is deletions used for? Packages removing files installed by other
packages?

Here the publication is entirely offloaded into the shell script,
which looks good to me. The same should be done for the restoration,
IMO.

> +endef
> +
> +# sstate-relocate
> +# Relocate the restored package files from the cache origin output directory
> +# to the current output directory (text paths and ELF RPATHs).
> +define sstate-relocate
> +	$(TOPDIR)/support/scripts/sstate-relocate.sh \
> +		--manifest "$(SSTATE_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.manifest" \
> +		--new-base-dir "$(BASE_DIR)" \
> +		--new-host-dir "$(HOST_DIR)" \
> +		--new-staging-dir "$(STAGING_DIR)" \
> +		--new-target-dir "$(TARGET_DIR)" \
> +		--new-binaries-dir "$(BINARIES_DIR)" \
> +		--patchelf "$(HOST_DIR)/bin/patchelf"
> +endef
> +
> +# sstate-restore-filelists
> +# Reconstruct pkg_size_before/pkg_size_after file lists from the restored phase
> +# artifacts so that finalization and package file-list generation remain
> +# complete on cache hits without rescanning the destination directories.
> +define sstate-restore-filelists
> +		HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \

Indentation is off.

> +		for phase in $(call sstate-expected-phases); do \
> +			case "$$phase" in \
> +				target) file_list="$(@D)/.files-list.txt";; \
> +				staging) file_list="$(@D)/.files-list-staging.txt";; \
> +				host) file_list="$(@D)/.files-list-host.txt";; \
> +				images) file_list="$(@D)/.files-list-images.txt";; \
> +				*) continue;; \
> +			esac; \
> +			$(TOPDIR)/support/scripts/sstate-artifacts.sh filelist \
> +				--tarball "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}-$${phase}.tar.gz" \
> +				--package "$($(PKG)_NAME)" \
> +				--output "$$file_list" || exit 1; \
> +		done

Wouldn't it be easier here to just let Buildroot do its "normal"
construction of the installed file lists, as if the package had been
normally installed, even though the configure/build/install was
replaced by a restore from cache?

> +endef
> +
> +# sstate-create-artifacts
> +# Create cache tarballs from pkg_size_after file lists for every expected
> +# phase. Called from .stamp_installed on cache miss. Empty phases produce
> +# valid empty tarballs.
> +define sstate-create-artifacts
> +	set -e; \
> +	HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
> +	PNAME="$($(PKG)_NAME)"; \
> +	test -n "$${HASH}" || exit 0; \
> +	mkdir -p "$(SSTATE_DIR)"; \
> +	for phase in $(call sstate-expected-phases); do \
> +		case "$$phase" in \
> +			target) file_list="$(@D)/.files-list.txt"; dir_list="$(@D)/.files-dirs.txt"; dest="$(TARGET_DIR)";; \
> +			staging) file_list="$(@D)/.files-list-staging.txt"; dir_list="$(@D)/.files-dirs-staging.txt"; dest="$(STAGING_DIR)";; \
> +			host) file_list="$(@D)/.files-list-host.txt"; dir_list="$(@D)/.files-dirs-host.txt"; dest="$(HOST_DIR)";; \
> +			images) file_list="$(@D)/.files-list-images.txt"; dir_list="$(@D)/.files-dirs-images.txt"; dest="$(BINARIES_DIR)";; \
> +			*) echo "WARNING: unknown sstate phase '$$phase'" >&2; continue;; \
> +		esac; \
> +		combined="$(@D)/.sstate-filelist-$$phase.$$$$"; \
> +		: > "$$combined"; \

Drop this line.

> +		[ ! -f "$$file_list" ] || cat "$$file_list" >> "$$combined"; \

And use > instead of >> here.

> +		[ ! -f "$$dir_list" ] || cat "$$dir_list" >> "$$combined"; \
> +		$(TOPDIR)/support/scripts/sstate-artifacts.sh capture \
> +			--file-list "$$combined" \
> +			--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
> +			--dest "$$dest"; \
> +		rm -f "$$combined"; \

I'm not fully clear on why "capture" and "publish-manifest" are two
separate things.

>  	done
> -	$(if $($(PKG)_MAIN_DOWNLOAD), \
> -		$(call DOWNLOAD, \
> -			$($(PKG)_MAIN_DOWNLOAD), \
> -			$(patsubst %,-p '%',$($(PKG)_DOWNLOAD_POST_PROCESS)) \
> -			$(patsubst %,-P '%',$($(PKG)_DOWNLOAD_POST_PROCESS_OPTS)) \
> -		) \
> -	)
> -	$(foreach p,$($(PKG)_ADDITIONAL_DOWNLOADS),$(call DOWNLOAD,$(p))$(sep))
> -	$(foreach hook,$($(PKG)_POST_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
> -	$(Q)mkdir -p $(@D)
> -	@$(call step_end,download)
> -	$(Q)touch $@
> +endef
>  
> -# Retrieve actual source archive, e.g. for prebuilt external toolchains
> -$(BUILD_DIR)/%/.stamp_actual_downloaded:
> -	@$(call step_start,actual-download)
> -	$(call DOWNLOAD,$($(PKG)_ACTUAL_SOURCE_SITE)/$($(PKG)_ACTUAL_SOURCE_TARBALL))
> -	$(Q)mkdir -p $(@D)
> -	@$(call step_end,actual-download)
> -	$(Q)touch $@
> +################################################################################
> +# Package phase recipe bodies
> +################################################################################
>  
> -# Unpack the archive
> -$(BUILD_DIR)/%/.stamp_extracted:
> -	@$(call step_start,extract)
> +# Non-empty when sstate-cache is enabled and the package hit marker exists.
> +# This is evaluated during recipe expansion, after .stamp_sstate_checked.
> +SSTATE_PHASE_HIT = $(and $(filter y,$(BR2_SSTATE_CACHE)),$(wildcard $(@D)/.sstate-hit))

I don't really like this to be a global variable. It's in fact more of
a function now, since it relies on $(@D) being the current package's
source directory.

> +
> +define sstate-extract-body
>  	@$(call MESSAGE,"Extracting")
>  	$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES))
>  	$(foreach hook,$($(PKG)_PRE_EXTRACT_HOOKS),$(call $(hook))$(sep))
>  	$(Q)mkdir -p $(@D)
>  	$($(PKG)_EXTRACT_CMDS)
> -# some packages have messed up permissions inside
>  	$(Q)chmod -R +rw $(@D)
>  	$(foreach hook,$($(PKG)_POST_EXTRACT_HOOKS),$(call $(hook))$(sep))
> -	@$(call step_end,extract)
> -	$(Q)touch $@
> -
> -# Rsync the source directory if the <pkg>_OVERRIDE_SRCDIR feature is
> -# used.
> -$(BUILD_DIR)/%/.stamp_rsynced:
> -	@$(call step_start,rsync)
> -	@$(call MESSAGE,"Syncing from source dir $(SRCDIR)")
> -	@mkdir -p $(@D)
> -	$(foreach hook,$($(PKG)_PRE_RSYNC_HOOKS),$(call $(hook))$(sep))
> -	@test -d $(SRCDIR) || (echo "ERROR: $(SRCDIR) does not exist" ; exit 1)
> -	rsync -au --chmod=u=rwX,go=rX $($(PKG)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
> -	$(foreach hook,$($(PKG)_POST_RSYNC_HOOKS),$(call $(hook))$(sep))
> -	@$(call step_end,rsync)
> -	$(Q)touch $@
> +endef
>  
> -# Patch
> -$(BUILD_DIR)/%/.stamp_patched:
> -	@$(call step_start,patch)
> +define sstate-patch-body
>  	@$(call MESSAGE,"Patching")
>  	$(foreach hook,$($(PKG)_PRE_PATCH_HOOKS),$(call $(hook))$(sep))
>  	$(foreach p,$($(PKG)_PATCH),$(APPLY_PATCHES) $(@D) $($(PKG)_DL_DIR) $(notdir $(p))$(sep))
> @@ -240,73 +427,37 @@ $(BUILD_DIR)/%/.stamp_patched:
>  		$(Q)$(APPLY_PATCHES) $(@D) $(dir) \*.patch$(sep)\
>  	)
>  	$(foreach hook,$($(PKG)_POST_PATCH_HOOKS),$(call $(hook))$(sep))
> -	@$(call step_end,patch)
> -	$(Q)touch $@
> -
> -# Check that all directories specified in BR2_GLOBAL_PATCH_DIR exist.
> -$(foreach dir,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)),\
> -	$(if $(wildcard $(dir)),,\
> -		$(error BR2_GLOBAL_PATCH_DIR contains nonexistent directory $(dir))))
> +endef
>  
> -# Configure
> -$(BUILD_DIR)/%/.stamp_configured:
> -	@$(call step_start,configure)
> -	@$(call MESSAGE,"Configuring")
> +define sstate-configure-body
>  	$(Q)mkdir -p $(HOST_DIR) $(TARGET_DIR) $(STAGING_DIR) $(BINARIES_DIR)
>  	$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES))
>  	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(call $(hook))$(sep))
> -	@$(call pkg_size_before,$(TARGET_DIR))
> -	@$(call pkg_size_before,$(STAGING_DIR),-staging)
> -	@$(call pkg_size_before,$(BINARIES_DIR),-images)
> -	@$(call pkg_size_before,$(HOST_DIR),-host)
> +	@$(call pkg_size_before,$(TARGET_DIR)) || exit 1
> +	@$(call pkg_size_before,$(STAGING_DIR),-staging) || exit 1
> +	@$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1
> +	@$(call pkg_size_before,$(HOST_DIR),-host) || exit 1
> +	@$(call MESSAGE,"Configuring")
>  	$(foreach hook,$($(PKG)_PRE_CONFIGURE_HOOKS),$(call $(hook))$(sep))
>  	$($(PKG)_CONFIGURE_CMDS)
>  	$(foreach hook,$($(PKG)_POST_CONFIGURE_HOOKS),$(call $(hook))$(sep))
> -	@$(call step_end,configure)
> -	$(Q)touch $@
> +endef
>  
> -# Build
> -$(BUILD_DIR)/%/.stamp_built:
> -	@$(call step_start,build)
> +define sstate-build-body
>  	@$(call MESSAGE,"Building")
>  	$(foreach hook,$($(PKG)_PRE_BUILD_HOOKS),$(call $(hook))$(sep))
>  	+$($(PKG)_BUILD_CMDS)
>  	$(foreach hook,$($(PKG)_POST_BUILD_HOOKS),$(call $(hook))$(sep))
> -	@$(call step_end,build)
> -	$(Q)touch $@
> +endef
>  
> -# Install to host dir
> -$(BUILD_DIR)/%/.stamp_host_installed:
> -	@$(call step_start,install-host)
> +define sstate-install-host-body
>  	@$(call MESSAGE,"Installing to host directory")
>  	$(foreach hook,$($(PKG)_PRE_INSTALL_HOOKS),$(call $(hook))$(sep))
>  	+$($(PKG)_INSTALL_CMDS)
>  	$(foreach hook,$($(PKG)_POST_INSTALL_HOOKS),$(call $(hook))$(sep))
> -	@$(call step_end,install-host)
> -	$(Q)touch $@
> +endef
>  
> -# Install to staging dir
> -#
> -# Some packages install libtool .la files alongside any installed
> -# libraries. These .la files sometimes refer to paths relative to the
> -# sysroot, which libtool will interpret as absolute paths to host
> -# libraries instead of the target libraries. Since this is not what we
> -# want, these paths are fixed by prefixing them with $(STAGING_DIR).
> -# As we configure with --prefix=/usr, this fix needs to be applied to
> -# any path that starts with /usr.
> -#
> -# To protect against the case that the output or staging directories or
> -# the pre-installed external toolchain themselves are under /usr, we first
> -# substitute away any occurrences of these directories with @BASE_DIR@,
> -# @STAGING_DIR@ and @TOOLCHAIN_EXTERNAL_INSTALL_DIR@ respectively.
> -#
> -# Note that STAGING_DIR can be outside BASE_DIR when the user sets
> -# BR2_HOST_DIR to a custom value. Note that TOOLCHAIN_EXTERNAL_INSTALL_DIR
> -# can be under @BASE_DIR@ when it's a downloaded toolchain, and can be
> -# empty when we use an internal toolchain.
> -#
> -$(BUILD_DIR)/%/.stamp_staging_installed:
> -	@$(call step_start,install-staging)
> +define sstate-install-staging-body
>  	@$(call MESSAGE,"Installing to staging directory")
>  	$(foreach hook,$($(PKG)_PRE_INSTALL_STAGING_HOOKS),$(call $(hook))$(sep))
>  	+$($(PKG)_INSTALL_STAGING_CMDS)
> @@ -330,8 +481,8 @@ $(BUILD_DIR)/%/.stamp_staging_installed:
>  			-e "s:$(STAGING_DIR):@STAGING_DIR@:g" \
>  			$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
>  				-e "s:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:g") \
> -			-e "s:\(['= ]\)/usr:\\1@STAGING_DIR@/usr:g" \
> -			-e "s:\(['= ]\)/lib:\\1@STAGING_DIR@/lib:g" \
> +			-e "s:\(['= ]\)/usr:\1@STAGING_DIR@/usr:g" \
> +			-e "s:\(['= ]\)/lib:\1@STAGING_DIR@/lib:g" \
>  			$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
>  				-e "s:@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):g") \
>  			-e "s:@STAGING_DIR@:$(STAGING_DIR):g" \
> @@ -343,47 +494,182 @@ $(BUILD_DIR)/%/.stamp_staging_installed:
>  			mv "$${la}.fixed" "$${la}"; \
>  		fi || exit 1; \
>  	done
> -	@$(call step_end,install-staging)
> -	$(Q)touch $@
> +endef
>  
> -# Install to images dir
> -$(BUILD_DIR)/%/.stamp_images_installed:
> -	@$(call step_start,install-image)
> +define sstate-install-target-body
> +	@$(call MESSAGE,"Installing to target")
> +	$(foreach hook,$($(PKG)_PRE_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
> +	+$($(PKG)_INSTALL_TARGET_CMDS)
> +	$(if $(BR2_INIT_SYSTEMD),$($(PKG)_INSTALL_INIT_SYSTEMD))
> +	$(if $(BR2_INIT_SYSV)$(BR2_INIT_BUSYBOX),$($(PKG)_INSTALL_INIT_SYSV))
> +	$(if $(BR2_INIT_OPENRC),$(or $($(PKG)_INSTALL_INIT_OPENRC),$($(PKG)_INSTALL_INIT_SYSV)))
> +	$(foreach hook,$($(PKG)_POST_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
> +endef
> +
> +define sstate-install-images-body
>  	@$(call MESSAGE,"Installing to images directory")
>  	$(foreach hook,$($(PKG)_PRE_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
>  	+$($(PKG)_INSTALL_IMAGES_CMDS)
>  	$(foreach hook,$($(PKG)_POST_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
> +endef
> +
> +define sstate-install-images-run
> +	$(sstate-install-images-body)
> +endef

Why this one does have an intermediate sstate-install-images-run?

> +
> +################################################################################
> +# Implicit targets -- produce a stamp file for each step of a package build
> +################################################################################
> +
> +# Retrieve the archive
> +$(BUILD_DIR)/%/.stamp_downloaded:
> +	@$(call step_start,download)
> +	$(call prepare-per-package-directory,$($(PKG)_FINAL_DOWNLOAD_DEPENDENCIES))
> +	$(foreach hook,$($(PKG)_PRE_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
> +# Only show the download message if it isn't already downloaded
> +	$(Q)for p in $($(PKG)_ALL_DOWNLOADS); do \
> +		if test ! -e $($(PKG)_DL_DIR)/`basename $$p` ; then \
> +			$(call MESSAGE,"Downloading") ; \
> +			break ; \
> +		fi ; \
> +	done
> +	$(if $($(PKG)_MAIN_DOWNLOAD), \
> +		$(call DOWNLOAD, \
> +			$($(PKG)_MAIN_DOWNLOAD), \
> +			$(patsubst %,-p '%',$($(PKG)_DOWNLOAD_POST_PROCESS)) \
> +			$(patsubst %,-P '%',$($(PKG)_DOWNLOAD_POST_PROCESS_OPTS)) \
> +		) \
> +	)
> +	$(foreach p,$($(PKG)_ADDITIONAL_DOWNLOADS),$(call DOWNLOAD,$(p))$(sep))
> +	$(foreach hook,$($(PKG)_POST_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
> +	$(Q)mkdir -p $(@D)
> +	@$(call step_end,download)
> +	$(Q)touch $@
> +
> +# Compute the package state signature and restore the cache artifacts if a
> +# complete entry exists. This is a separate step ordered after all dependency
> +# hash steps so that dependency signatures are deterministic.
> +$(BUILD_DIR)/%/.stamp_sstate_checked:
> +	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
> +		rm -f "$(@D)/.sstate-hit"; \
> +		$(call sstate-compute-hash) || exit 1; \
> +		echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
> +		mkdir -p "$(SSTATE_DIR)"; \
> +		SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
> +		exec 9>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${SSTATE_HASH}"; \
> +		flock -x 9; \
> +		$(call sstate-check-cache); \
> +		if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
> +			$(call MESSAGE,"sstate cache hit - restoring artifacts"); \
> +			$(call sstate-restore-all); \
> +			if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
> +				if ! $(call sstate-relocate); then \
> +					echo "WARNING: sstate relocation failed for $($(PKG)_NAME) - rebuilding" >&2; \
> +					SSTATE_CACHE_HIT="no"; \
> +				fi; \
> +			fi; \
> +			if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
> +				touch "$(@D)/.sstate-hit"; \
> +			fi; \
> +		fi; \
> +		flock -u 9 || true; \
> +	fi
> +	$(Q)touch $@
> +
> +# Retrieve actual source archive, e.g. for prebuilt external toolchains
> +$(BUILD_DIR)/%/.stamp_actual_downloaded:
> +	@$(call step_start,actual-download)
> +	$(call DOWNLOAD,$($(PKG)_ACTUAL_SOURCE_SITE)/$($(PKG)_ACTUAL_SOURCE_TARBALL))
> +	$(Q)mkdir -p $(@D)
> +	@$(call step_end,actual-download)
> +	$(Q)touch $@
> +
> +# Unpack the archive
> +$(BUILD_DIR)/%/.stamp_extracted:
> +	@$(call step_start,extract)
> +	$(sstate-extract-body)
> +	@$(call step_end,extract)
> +	$(Q)touch $@
> +$(BUILD_DIR)/%/.stamp_rsynced:
> +	@$(call step_start,rsync)
> +	@$(call MESSAGE,"Syncing from source dir $(SRCDIR)")
> +	@mkdir -p $(@D)
> +	$(foreach hook,$($(PKG)_PRE_RSYNC_HOOKS),$(call $(hook))$(sep))
> +	@test -d $(SRCDIR) || (echo "ERROR: $(SRCDIR) does not exist" ; exit 1)
> +	rsync -au --chmod=u=rwX,go=rX $($(PKG)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
> +	$(foreach hook,$($(PKG)_POST_RSYNC_HOOKS),$(call $(hook))$(sep))

This should also be moved into a ...-rsync-body function for
consistency.

> +	@$(call step_end,rsync)
> +	$(Q)touch $@
> +
> +# Patch
> +$(BUILD_DIR)/%/.stamp_patched:
> +	@$(call step_start,patch)
> +	$(sstate-patch-body)

Moving all the code into $(sstate-...-body) should be in a preparation
commit. But we need to find a better name, because it's not related to
sstate at all. pkg_patch, pkg_configure, pkg_build? pkg_patch_step,
pkg_configure_step, pkg_build_step?

> +	@$(call step_end,patch)
> +	$(Q)touch $@
> +
> +$(BUILD_DIR)/%/.stamp_configured:
> +	@$(call step_start,configure)
> +	$(if $(SSTATE_PHASE_HIT),\
> +		@echo ">>> $($(PKG)_NAME)  Skipping configure (sstate cache hit)",\
> +		$(sstate-configure-body))
> +	@$(call step_end,configure)
> +	$(Q)touch $@
> +
> +$(BUILD_DIR)/%/.stamp_built:
> +	@$(call step_start,build)
> +	$(if $(SSTATE_PHASE_HIT),\
> +		@echo ">>> $($(PKG)_NAME)  Skipping building (sstate cache hit)",\
> +		$(sstate-build-body))
> +	@$(call step_end,build)
> +	$(Q)touch $@
> +$(BUILD_DIR)/%/.stamp_host_installed:
> +	@$(call step_start,install-host)
> +	$(if $(SSTATE_PHASE_HIT),\
> +		@echo ">>> $($(PKG)_NAME)  Skipping install to host (sstate cache hit)",\
> +		$(sstate-install-host-body))
> +	@$(call step_end,install-host)
> +	$(Q)touch $@
> +
> +$(BUILD_DIR)/%/.stamp_images_installed:
> +	@$(call step_start,install-image)
> +	$(if $(SSTATE_PHASE_HIT),\
> +		@echo ">>> $($(PKG)_NAME)  Skipping install to images (sstate cache hit)",\
> +		$(sstate-install-images-run))
>  	@$(call step_end,install-image)
>  	$(Q)touch $@
>  
>  # Install to target dir
>  $(BUILD_DIR)/%/.stamp_target_installed:
>  	@$(call step_start,install-target)
> -	@$(call MESSAGE,"Installing to target")
> -	$(foreach hook,$($(PKG)_PRE_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
> -	+$($(PKG)_INSTALL_TARGET_CMDS)
> -	$(if $(BR2_INIT_SYSTEMD),\
> -		$($(PKG)_INSTALL_INIT_SYSTEMD))
> -	$(if $(BR2_INIT_SYSV)$(BR2_INIT_BUSYBOX),\
> -		$($(PKG)_INSTALL_INIT_SYSV))
> -	$(if $(BR2_INIT_OPENRC), \
> -		$(or $($(PKG)_INSTALL_INIT_OPENRC), \
> -			$($(PKG)_INSTALL_INIT_SYSV)))
> -	$(foreach hook,$($(PKG)_POST_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
> +	$(if $(SSTATE_PHASE_HIT),\
> +		@echo ">>> $($(PKG)_NAME)  Skipping install to target (sstate cache hit)",\
> +		$(sstate-install-target-body))
>  	$(Q)if test -n "$($(PKG)_CONFIG_SCRIPTS)" ; then \
>  		$(RM) -f $(addprefix $(TARGET_DIR)/usr/bin/,$($(PKG)_CONFIG_SCRIPTS)) ; \
>  	fi
>  	@$(call step_end,install-target)
>  	$(Q)touch $@
> -
> -# Final installation step, completed when all installation steps
> -# (host, images, staging, target) have completed
>  $(BUILD_DIR)/%/.stamp_installed:
> -	@$(call pkg_size_after,$(TARGET_DIR))
> -	@$(call pkg_size_after,$(STAGING_DIR),-staging)
> -	@$(call pkg_size_after,$(BINARIES_DIR),-images)
> -	@$(call pkg_size_after,$(HOST_DIR),-host)
> -	@$(call check_bin_arch)
> +	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
> +		$(call sstate-restore-filelists); \
> +		echo ">>> $($(PKG)_NAME)  Skipping install finalize (sstate cache hit)"; \

So I've suggested earlier that those file lists be re-created
"normally", with the same logic already used today (and with your code
when there is a cache miss).

> +	else \
> +		$(call pkg_size_after,$(TARGET_DIR)) || exit 1; \
> +		$(call pkg_size_after,$(STAGING_DIR),-staging) || exit 1; \
> +		$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1; \
> +		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
> +		$(call check_bin_arch) || exit 1; \

Are these || exit 1 needed? I guess yes because we are in a single
shell command, but if you keep $(call pkg_size_after...) executed
normally, we can preserve things as they were.

> +		if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
> +			HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
> +			mkdir -p "$(SSTATE_DIR)"; \
> +			exec 8>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${HASH}"; \
> +			flock -x 8; \
> +			( $(call sstate-create-artifacts) ) || { flock -u 8; exit 1; }; \
> +			$(call sstate-manifest-publish) || { flock -u 8; exit 1; }; \
> +			flock -u 8; \
> +		fi; \

And only this would have to be done, i.e create the entry in the
cache.

> +	fi
>  	$(Q)touch $@
>  
>  # Remove package sources
> @@ -781,6 +1067,16 @@ ifneq ($(1),host-skeleton)
>  $(2)_DEPENDENCIES += host-skeleton
>  endif
>  
> +# sstate-cache needs host-patchelf available before any package restore so
> +# that restored host/staging ELF files can be relocated immediately.
> +ifeq ($$(BR2_SSTATE_CACHE),y)
> +ifneq ($(1),host-skeleton)
> +ifneq ($(1),host-patchelf)
> +$(2)_DEPENDENCIES += host-patchelf
> +endif
> +endif
> +endif

Do you have an example where patchelf was actually needed?

> +
>  ifneq ($$(filter cvs git svn,$$($(2)_SITE_METHOD)),)
>  $(2)_DOWNLOAD_DEPENDENCIES += \
>  	$(BR2_GZIP_HOST_DEPENDENCY) \
> @@ -852,6 +1148,15 @@ $(2)_TARGET_EXTRACT =		$$($(2)_DIR)/.stamp_extracted
>  $(2)_TARGET_SOURCE =		$$($(2)_DIR)/.stamp_downloaded
>  $(2)_TARGET_ACTUAL_SOURCE =	$$($(2)_DIR)/.stamp_actual_downloaded
>  $(2)_TARGET_DIRCLEAN =		$$($(2)_DIR)/.stamp_dircleaned
> +$(2)_TARGET_SSTATE_CHECKED =	$$($(2)_DIR)/.stamp_sstate_checked
> +
> +# sstate-cache: per-package state files (virtual packages have no build output)
> +ifeq ($$(BR2_SSTATE_CACHE),y)
> +ifneq ($$($(2)_IS_VIRTUAL),YES)
> +$(2)_SSTATE_HASH_FILE = $$($(2)_DIR)/.sstate-hash
> +$(2)_SSTATE_HIT_FILE = $$($(2)_DIR)/.sstate-hit
> +endif # !virtual
> +endif # BR2_SSTATE_CACHE
>  
>  # default extract command
>  $(2)_EXTRACT_CMDS ?= \
> @@ -963,6 +1268,18 @@ $(1)-extract:			$$($(2)_TARGET_EXTRACT)
>  $$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SOURCE)
>  $$($(2)_TARGET_EXTRACT): | $$($(2)_FINAL_EXTRACT_DEPENDENCIES)
>  
> +ifeq ($$(BR2_SSTATE_CACHE),y)
> +$(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
> +$$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
> +ifeq ($$($(2)_OVERRIDE_SRCDIR),)
> +$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_SOURCE)
> +else
> +$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_RSYNC)
> +endif
> +$$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SSTATE_CHECKED)
> +$$($(2)_TARGET_CONFIGURE):	$$($(2)_TARGET_SSTATE_CHECKED)

I'm not fully convinced by the sequencing here. What is the rationale?

Also, does this handle well the special case of DOWNLOAD_DEPENDENCIES
and EXTRACT_DEPENDENCIES ?

Overall, if this patch could be split up into smaller pieces, it would
be nice. I've proposed some suggestions above, but even things like
"adding the sstate-checked" step could be done separately, and then
actually hooked up with the rest in a later patch, or something like
that.

Lots of comments, but overall I find still mostly understandable.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
